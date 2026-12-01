-- Se o produto passa por esterilização (1 = sim, 0 = não).
-- Só produtos de venda com fg_esteriliza = 1 e estoque podem entrar num ciclo de esterilização.
-- Ex.: joias = 1; soluções e itens de higiene vendidos à cliente = 0.
-- Os produtos que já existem ficam com 1, para nada sumir do ciclo: desmarque no cadastro os que não esterilizam.
ALTER TABLE produto
    ADD COLUMN fg_esteriliza TINYINT(1) NOT NULL DEFAULT 1 AFTER fg_finalidade;
