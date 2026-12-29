SELECT COUNT(*) AS COUNT
FROM ECOLI_DATA
WHERE (GENOTYPE & 2) = 0
  AND ((GENOTYPE & 1) > 0 OR (GENOTYPE & 4) > 0);

# 형질과 비트 값 매핑: 2진수 자릿수 기준으로 1번 형질 = 1 (0001), 2번 형질 = 2 (0010), 3번 형질 = 4 (0100)
# 2번 형질 미보유: GENOTYPE & 2 = 0
# 1번 또는 3번 형질 보유: (GENOTYPE & 1) > 0 OR (GENOTYPE & 4) > 0
