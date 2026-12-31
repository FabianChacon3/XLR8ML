"""Verify an explicitly selected campaign. Historical integrity.json is preserved."""
import argparse
from pathlib import Path
from verify_campaign import verify

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("campaign",type=Path,help="Directory containing campaign.json")
    verify(parser.parse_args().campaign)
