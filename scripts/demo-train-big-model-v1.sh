#!/bin/bash
set -e

cd ~/word2vec

echo "Training Word2Vec on Wikipedia..."

./bin/word2vec \
-train data/wiki_small.txt \
-output data/wiki_vectors.bin \
-size 300 \
-window 5 \
-negative 5 \
-threads 8 \
-iter 3 \
-min-count 1 \
-binary 1

echo ""
echo "DONE"
echo "Model: data/wiki_vectors.bin"
