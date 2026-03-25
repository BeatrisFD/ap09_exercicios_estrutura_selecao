-- 1.5 Resolva o problema disponível no link a seguir.
-- https://www.beecrowd.com.br/judge/en/problems/view/1048

/* DO $$
DECLARE
    salario NUMERIC := ROUND(fn_real_aleatorio_entre(1, 3000), 2);
    reajuste NUMERIC;
    percentual INT;
    novo_salario NUMERIC;
BEGIN
    percentual :=
        CASE
            WHEN salario <= 400 THEN 15
            WHEN salario <= 800 THEN 12
            WHEN salario <= 1200 THEN 10
            WHEN salario <= 2000 THEN 7
            ELSE 4
        END;

    reajuste := salario * percentual / 100;
    novo_salario := salario + reajuste;

    RAISE NOTICE 'Novo salario: %', ROUND(novo_salario,2);
    RAISE NOTICE 'Reajuste ganho: %', ROUND(reajuste,2);
    RAISE NOTICE 'Em percentual: % %%', percentual;
END;
$$ */

/* DO $$
DECLARE
    salario NUMERIC := ROUND(fn_real_aleatorio_entre(1, 3000), 2);
    reajuste NUMERIC;
    percentual INT;
    novo_salario NUMERIC;
BEGIN
    IF salario <= 400 THEN
        percentual := 15;
    ELSIF salario <= 800 THEN
        percentual := 12;
    ELSIF salario <= 1200 THEN
        percentual := 10;
    ELSIF salario <= 2000 THEN
        percentual := 7;
    ELSE
        percentual := 4;
    END IF;

    reajuste := salario * percentual / 100;
    novo_salario := salario + reajuste;

    RAISE NOTICE 'Novo salario: %', ROUND(novo_salario,2);
    RAISE NOTICE 'Reajuste ganho: %', ROUND(reajuste,2);
    RAISE NOTICE 'Em percentual: % %%', percentual;
END;
$$ */

-- 1.4 Um comerciante comprou um produto e quer vendê-lo com um lucro de 45% se o valor
-- da compra for menor que R$20. Caso contrário, ele deseja lucro de 30%. Faça um
-- programa que, dado o valor do produto, calcula o valor de venda.
/* DO $$
DECLARE
    valor_compra NUMERIC := fn_real_aleatorio_entre(1, 30);
    valor_venda NUMERIC;
BEGIN
    CASE
    WHEN valor_compra < 20 THEN
            valor_venda := valor_compra * 1.45;
        ELSE
            valor_venda := valor_compra * 1.30;
    END CASE;
    RAISE NOTICE 'Valor de compra: R$ %', ROUND(valor_compra, 2);
    RAISE NOTICE 'Valor de venda: R$ %', ROUND(valor_venda, 2);
END;
$$ */

/* DO $$
DECLARE
    valor_compra NUMERIC := fn_real_aleatorio_entre(1, 30);
    valor_venda NUMERIC;
BEGIN
    IF valor_compra < 20 THEN
        valor_venda := valor_compra * 1.45;
    ELSE
        valor_venda := valor_compra * 1.30;
    END IF;

    RAISE NOTICE 'Valor de compra: R$ %', ROUND(valor_compra, 2);
    RAISE NOTICE 'Valor de venda: R$ %', ROUND(valor_venda, 2);
END;
$$; */

-- 1.3 Faça um programa que opera de acordo com o seguinte menu.
-- Opções: 1 - Soma ; 2 - Subtração ; 3 - Multiplicação ; 4 - Divisão
-- Cada operação envolve dois números inteiros. O resultado deve ser exibido no formato 
-- op1 op op2 = res ; Exemplo: 2 + 3 = 5
/* DO $$
DECLARE
    op INT := fn_valor_aleatorio_entre(1, 4);
    op1 INT := fn_valor_aleatorio_entre(1, 100);
    op2 INT := fn_valor_aleatorio_entre(1, 100);
    res NUMERIC;
    simbolo TEXT;
BEGIN
    CASE op
        WHEN 1 THEN
            res := op1 + op2;
            simbolo := '+';
        WHEN 2 THEN
            res := op1 - op2;
            simbolo := '-';
        WHEN 3 THEN
            res := op1 * op2;
            simbolo := '*';
        WHEN 4 THEN
            res := op1 / op2;
            simbolo := '/';
    END CASE;
    RAISE NOTICE '% % % = %', op1, simbolo, op2, res;
END;
$$ */

/* DO $$
DECLARE
    op INT := fn_valor_aleatorio_entre(1, 4);
    op1 INT := fn_valor_aleatorio_entre(1, 100);
    op2 INT := fn_valor_aleatorio_entre(1, 100);
    resultado NUMERIC;
    simbolo TEXT;
BEGIN
    RAISE NOTICE 'Valor 1: %; Valor 2: %', op1, op2;
    IF op = 1 THEN
        resultado := op1 + op2;
        simbolo := '+';
    ELSEIF op = 2 THEN
        resultado := op1 - op2;
        simbolo := '-';
    ELSEIF op = 3 THEN
        resultado := op1 * op2;
        simbolo := '*';
    ELSEIF op = 4 THEN
        resultado := op1 / op2;
        simbolo := '/';
    END IF;
    RAISE NOTICE '% % % = %', op1, simbolo, op2, resultado;
END;
$$ */

-- 1.2 Faça um programa que exibe se um número inteiro é múltiplo de 3 ou de 5.
/* DO $$
DECLARE
    num INT := fn_valor_aleatorio_entre(1, 100);
BEGIN
    RAISE NOTICE 'Número: %', num;
    CASE
    WHEN num % 3 = 0 OR num % 5 = 0 THEN
        RAISE NOTICE 'É múltiplo de 3 ou de 5';
    ELSE
        RAISE NOTICE 'Não é múltiplo de 3 nem de 5';
    END CASE;
END;
$$ */

/* DO $$
DECLARE
    num INT := fn_valor_aleatorio_entre(1, 100);
BEGIN
    RAISE NOTICE 'Número: %', num;
    IF num % 3 = 0 OR num % 5 = 0 THEN
        RAISE NOTICE 'É múltiplo de 3 ou 5';
    ELSE
        RAISE NOTICE 'Não é múltiplo 3 nem de 5';
    END IF;
END;
$$ */

-- 1.1 Faça um programa que exibe se um número inteiro é múltiplo de 3.
/* DO $$
DECLARE
    num INT := fn_valor_aleatorio_entre(1, 100);
BEGIN
    RAISE NOTICE 'Número: %', num;
    CASE
        WHEN num % 3 = 0 THEN
            RAISE NOTICE 'É múltiplo de 3';
        ELSE
            RAISE NOTICE 'Não é múltiplo de 3';
    END CASE;
END;
$$ */

/* DO $$ 
DECLARE
    num INT := fn_valor_aleatorio_entre(1, 100);
BEGIN
    RAISE NOTICE 'Número: %', num;
    IF num % 3 = 0 THEN
        RAISE NOTICE 'É múltiplo de 3';
    ELSE
        RAISE NOTICE 'Não é múltiplo de 3';
    END IF;
END;
$$ */