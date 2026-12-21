// Menu CFU Playground (VexRiscv + TFLM C++) para perfilar y verificar HAR-1D-CNN INT8.
#include "proj_menu.h"

#include <stdint.h>
#include <stdio.h>

#include "menu.h"
#include "models/har_1d/g_har_1d_model_data.h"
#include "models/har_1d/har_sample_inputs.h"
#include "perf.h"
#include "tflite.h"

namespace {

int argmax6(const int8_t* v) {
  int best = 0;
  for (int i = 1; i < 6; ++i) {
    if (v[i] > v[best]) best = i;
  }
  return best;
}

void do_har_1d_profile() {
  puts("HAR_1D_START");
  tflite_load_model(g_har_1d_model_data, g_har_1d_model_data_len);

  puts("PROFILE_SAMPLE,0,Caminar");
  tflite_set_input(kHarSampleInputs[0]);
  tflite_classify();
  int8_t* out0 = tflite_get_output();
  printf("PROFILE_OUT,%d,%d,%d,%d,%d,%d\n",
         (int)out0[0], (int)out0[1], (int)out0[2],
         (int)out0[3], (int)out0[4], (int)out0[5]);

  int exact_match = 0;
  int pred_match = 0;
  for (int i = 0; i < kNumHarSamples; ++i) {
    tflite_set_input(kHarSampleInputs[i]);
    uint64_t c0 = perf_get_mcycle64();
    tflite_classify();
    uint64_t c1 = perf_get_mcycle64();
    int8_t* out = tflite_get_output();
    int pred = argmax6(out);
    int ref_pred = argmax6(kHarSampleRefOut[i]);
    int ok_exact = 1;
    for (int c = 0; c < 6; ++c) {
      if (out[c] != kHarSampleRefOut[i][c]) ok_exact = 0;
    }
    int ok_pred = (pred == ref_pred) ? 1 : 0;
    exact_match += ok_exact;
    pred_match += ok_pred;
    printf("VERIFY_SAMPLE,%d,%s,%d,%d,%d,%d,%llu\n",
           i, kHarSampleNames[i], pred, ref_pred, ok_exact, ok_pred,
           (unsigned long long)(c1 - c0));
  }
  printf("HAR_1D_DONE,exact_match=%d/%d,pred_match=%d/%d\n",
         exact_match, kNumHarSamples, pred_match, kNumHarSamples);
}

struct Menu MENU = {
    "Perfilamiento XLR8ML HAR-1D-CNN (TFLM)",
    "har_1d",
    {
        MENU_ITEM('1', "Perfilar por operador y verificar 6 muestras reales", do_har_1d_profile),
        MENU_END,
    },
};

}  // namespace

extern "C" void do_proj_menu() { menu_run(&MENU); }
