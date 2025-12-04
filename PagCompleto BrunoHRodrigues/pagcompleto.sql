-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Tempo de geração: 04/12/2025 às 01:46
-- Versão do servidor: 11.4.9-MariaDB
-- Versão do PHP: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `pagcompleto`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `clientes`
--

DROP TABLE IF EXISTS `clientes`;
CREATE TABLE IF NOT EXISTS `clientes` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nome` text DEFAULT NULL,
  `cpf_cnpj` varchar(50) DEFAULT NULL,
  `email` text DEFAULT NULL,
  `tipo_pessoa` text DEFAULT NULL,
  `data_nasc` date DEFAULT NULL,
  `id_loja` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9485 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `clientes`
--

INSERT INTO `clientes` (`id`, `nome`, `cpf_cnpj`, `email`, `tipo_pessoa`, `data_nasc`, `id_loja`) VALUES
(8796, 'Emanuelly Alice Alessandra de Paula', '96446953722', 'emanuellyalice@ecompleto.com.br', 'F', '1988-01-18', 90),
(5789, 'Renato Ryan Lopes', '78891957615', 'renato_ryan@ecompleto.com.br', 'F', '1947-02-08', 92),
(6748, 'Kauê Bryan Souza', '55782338806', 'kauesouza@ecompleto.com.br', 'F', '1945-06-27', 90),
(6872, 'Samuel Emanuel Castro', '85673855800', 'samuel.castro@ecompleto.com.br', 'F', '1988-11-05', 115),
(6716, 'Raquel Nicole Moura', '36118844720', 'raquelnicole_moura@ecompleto.com.br', 'F', '1990-02-20', 98),
(4802, 'Fernando Julio Ramos', '20499776461', 'fernando_julio99@ecompleto.com.br', 'F', '1999-09-11', 97),
(9484, 'Kevin Yuri Pedro Lopes', '95829123088', 'kevinpedro@ecompleto.com.br', 'F', '1996-06-03', 94),
(1830, 'Thales André Pereira', '13440817709', 'samuel.castro@ecompleto.com.br', 'F', '1995-04-07', 90),
(2280, 'Heloisa Valentina Fabiana Moura', '99386767660', 'heloisavalentina@ecompleto.com.br', 'F', '1984-12-12', 92);

-- --------------------------------------------------------

--
-- Estrutura para tabela `formas_pagamento`
--

DROP TABLE IF EXISTS `formas_pagamento`;
CREATE TABLE IF NOT EXISTS `formas_pagamento` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `descricao` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `formas_pagamento`
--

INSERT INTO `formas_pagamento` (`id`, `descricao`) VALUES
(1, 'Boleto Bancário'),
(2, 'Depósito Bancário'),
(3, 'Cartão de Crédito');

-- --------------------------------------------------------

--
-- Estrutura para tabela `gateways`
--

DROP TABLE IF EXISTS `gateways`;
CREATE TABLE IF NOT EXISTS `gateways` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `descricao` text DEFAULT NULL,
  `endpoint` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `gateways`
--

INSERT INTO `gateways` (`id`, `descricao`, `endpoint`) VALUES
(1, 'PAGCOMPLETO', 'https://api11.ecompleto.com.br/'),
(2, 'CIELO', 'https://api.cielo.com.br/v1/transactions/'),
(3, 'PAGSEGURO', 'https://api.pagseguro.com.br/transactions/');

-- --------------------------------------------------------

--
-- Estrutura para tabela `lojas_gateway`
--

DROP TABLE IF EXISTS `lojas_gateway`;
CREATE TABLE IF NOT EXISTS `lojas_gateway` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_loja` int(11) DEFAULT NULL,
  `id_gateway` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `lojas_gateway`
--

INSERT INTO `lojas_gateway` (`id`, `id_loja`, `id_gateway`) VALUES
(1, 90, 1),
(2, 92, 2),
(3, 115, 1),
(4, 98, 1),
(5, 97, 1),
(6, 94, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos`
--

DROP TABLE IF EXISTS `pedidos`;
CREATE TABLE IF NOT EXISTS `pedidos` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `valor_total` decimal(12,2) DEFAULT NULL,
  `valor_frete` decimal(12,2) DEFAULT NULL,
  `data` timestamp NULL DEFAULT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_loja` int(11) DEFAULT NULL,
  `id_situacao` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=98311 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pedidos`
--

INSERT INTO `pedidos` (`id`, `valor_total`, `valor_frete`, `data`, `id_cliente`, `id_loja`, `id_situacao`) VALUES
(98302, 250.74, 33.40, '2021-08-20 03:00:00', 8796, 90, 1),
(98303, 583.92, 57.85, '2021-08-23 03:00:00', 5789, 92, 1),
(98304, 97.25, 17.50, '2021-08-23 03:00:00', 6748, 90, 2),
(98305, 66.89, 22.55, '2021-08-25 03:00:00', 6872, 115, 2),
(98306, 115.90, 19.50, '2021-08-25 03:00:00', 6716, 98, 1),
(98307, 153.72, 25.50, '2021-08-25 03:00:00', 4802, 97, 1),
(98308, 87.90, 13.50, '2021-08-26 03:00:00', 9484, 94, 1),
(98309, 223.90, 28.75, '2021-08-27 03:00:00', 1830, 90, 2),
(98310, 58.90, 19.85, '2021-08-27 03:00:00', 2280, 92, 1);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedidos_pagamentos`
--

DROP TABLE IF EXISTS `pedidos_pagamentos`;
CREATE TABLE IF NOT EXISTS `pedidos_pagamentos` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_pedido` int(11) DEFAULT NULL,
  `id_formapagto` int(11) DEFAULT NULL,
  `qtd_parcelas` int(11) DEFAULT NULL,
  `retorno_intermediador` text DEFAULT NULL,
  `data_processamento` text DEFAULT NULL,
  `num_cartao` varchar(50) DEFAULT NULL,
  `nome_portador` varchar(50) DEFAULT NULL,
  `codigo_verificacao` int(11) DEFAULT NULL,
  `vencimento` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=103022 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pedidos_pagamentos`
--

INSERT INTO `pedidos_pagamentos` (`id`, `id_pedido`, `id_formapagto`, `qtd_parcelas`, `retorno_intermediador`, `data_processamento`, `num_cartao`, `nome_portador`, `codigo_verificacao`, `vencimento`) VALUES
(103013, 98302, 3, 4, NULL, NULL, '5236387041984690', 'Elisa Adriana Barbosa', 319, '2022-08'),
(103014, 98303, 3, 2, NULL, NULL, '5372472213342610', 'Renato Ryan', 848, '2022-03'),
(103015, 98304, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(103016, 98305, 2, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(103017, 98306, 3, 1, NULL, NULL, '4929521310619600', 'Raquel Moura', 721, '2023-03'),
(103018, 98307, 3, 1, NULL, NULL, '4275824466404380', 'Fernando Julio', 482, '2022-05'),
(103019, 98308, 3, 5, NULL, NULL, '5167913943407160', 'Kevin Pedro', 441, '2022-10'),
(103020, 98309, 2, 1, NULL, NULL, NULL, NULL, NULL, NULL),
(103021, 98310, 1, 1, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedido_situacao`
--

DROP TABLE IF EXISTS `pedido_situacao`;
CREATE TABLE IF NOT EXISTS `pedido_situacao` (
  `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  `descricao` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Despejando dados para a tabela `pedido_situacao`
--

INSERT INTO `pedido_situacao` (`id`, `descricao`) VALUES
(1, 'Aguardando Pagamento'),
(2, 'Pagamento Identificado'),
(3, 'Pedido Cancelado');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
