#!/usr/bin/env python3
"""Flat gauge-equivalent replicas; not a Wilson-ensemble simulation."""
import argparse
import csv
import sys
import numpy as np
from scipy.special import ive


def B(t):
    return 1.0 if t == 0 else 2.0 * ive(1, t) / t


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--samples', type=int, default=500_000)
    p.add_argument('--seed', type=int, default=20261128)
    p.add_argument('--beta', type=float, nargs='+', default=[0.25, 0.5, 1, 2, 4, 8])
    args = p.parse_args()
    if args.samples < 2 or any(b < 0 for b in args.beta):
        p.error('samples >= 2 and beta >= 0 required')
    rng = np.random.default_rng(args.seed)
    u = rng.standard_normal((args.samples, 4))
    u /= np.linalg.norm(u, axis=1, keepdims=True)
    action = 12 * (1 - u[:, 0])
    writer = csv.writer(sys.stdout, lineterminator='\n')
    writer.writerow(['beta', 'samples', 'seed', 'mc_mean', 'standard_error', 'exact_mean', 'aligned_mean'])
    for beta in args.beta:
        weights = np.exp(-beta * action)
        writer.writerow([beta, args.samples, args.seed, float(weights.mean()), float(weights.std(ddof=1)/np.sqrt(args.samples)), float(B(12*beta)), 1.0])


if __name__ == '__main__':
    main()
