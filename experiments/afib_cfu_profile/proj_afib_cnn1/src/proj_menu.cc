// Menu CFU Playground (VexRiscv + TFLM C++) para perfilar y verificar AFib CNN1 INT8.
#include "proj_menu.h"

#include <stdint.h>
#include <stdio.h>

#include "menu.h"
#include "models/afib_cnn1/afib_sample_inputs.h"
#include "models/afib_cnn1/g_afib_cnn1_model_data.h"
#include "perf.h"
#include "tflite.h"

namespace {

int argmax3(const int8_t* v) {
  int best = 0;
  if (v[1] > v[best]) best = 1;
  if (v[2] > v[best]) best = 2;
  return best;
}

void do_afib_cnn1_profile() {
  puts("AFIB_CNN1_START");
  tflite_load_model(g_afib_cnn1_model_data, g_afib_cnn1_model_data_len);

  // 1) Perfilamiento completo por operador sobre la muestra real AFib (indice 1)
  puts("PROFILE_SAMPLE,1,AFib");
  tflite_set_input(kAfibSampleInputs[1]);
  tflite_classify();
  int8_t* out1 = tflite_get_output();
  printf("PROFILE_OUT,%d,%d,%d\n", (int)out1[0], (int)out1[1], (int)out1[2]);

  // 2) Verificacion exacta de logits INT8 en las 3 muestras reales de X_test
  int exact_match = 0;
  int pred_match = 0;
  for (int i = 0; i < kNumAfibSamples; ++i) {
    tflite_set_input(kAfibSampleInputs[i]);
    uint64_t c0 = perf_get_mcycle64();
    tflite_classify();
    uint64_t c1 = perf_get_mcycle64();
    int8_t* out = tflite_get_output();
    int pred = argmax3(out);
    int ref_pred = argmax3(kAfibSampleRefOut[i]);
    int ok_exact = (out[0] == kAfibSampleRefOut[i][0] &&
                    out[1] == kAfibSampleRefOut[i][1] &&
                    out[2] == kAfibSampleRefOut[i][2]) ? 1 : 0;
    int ok_pred = (pred == ref_pred) ? 1 : 0;
    exact_match += ok_exact;
    pred_match += ok_pred;
    printf("VERIFY_SAMPLE,%d,%s,%d,%d,%d,%d,%d,%d,%d,%d,%d,%llu\n",
           i,
           kAfibSampleNames[i],
           (int)out[0], (int)out[1], (int)out[2],
           (int)kAfibSampleRefOut[i][0], (int)kAfibSampleRefOut[i][1], (int)kAfibSampleRefOut[i][2],
           pred, ref_pred, ok_exact,
           (unsigned long long)(c1 - c0));
  }
  printf("AFIB_CNN1_DONE,exact_match=%d/%d,pred_match=%d/%d\n",
         exact_match, kNumAfibSamples, pred_match, kNumAfibSamples);
}

struct Menu MENU = {
    "Perfilamiento XLR8ML AFib CNN1 (TFLM)",
    "afib_cnn1",
    {
        MENU_ITEM('1', "Perfilar por operador y verificar 3 muestras reales", do_afib_cnn1_profile),
        MENU_END,
    },
};

}  // namespace

extern "C" void do_proj_menu() { menu_run(&MENU); }
