#!/bin/bash

# Calculadora de juros simples
# Formula: J = (P * R * T) / 100

echo "=== Calculadora de Juros Simples ==="

read -p "Introduza o principal (capital): " principal
read -p "Introduza a taxa de juros (% ao ano): " rate
read -p "Introduza o periodo de tempo (anos): " time

interest=$(echo "scale=2; ($principal * $rate * $time) / 100" | bc)
total=$(echo "scale=2; $principal + $interest" | bc)

echo "Juros simples: $interest"
echo "Montante total: $total"
