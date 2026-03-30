-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 13-Maio-2024 às 23:44
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `minhabasededados`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `categorias`
--

CREATE TABLE `categorias` (
  `ID` int(11) NOT NULL,
  `Nome` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `categorias`
--

INSERT INTO `categorias` (`ID`, `Nome`) VALUES
(1, 'Eletrónicos'),
(2, 'Roupas'),
(3, 'Alimentos'),
(4, 'Decoração'),
(5, 'Livros'),
(6, 'Cosméticos'),
(7, 'Brinquedos'),
(8, 'Ferramentas'),
(9, 'Desporto'),
(10, 'Jogos');

-- --------------------------------------------------------

--
-- Estrutura da tabela `clientes`
--

CREATE TABLE `clientes` (
  `ID` int(11) NOT NULL,
  `Nome` varchar(100) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Telefone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `clientes`
--

INSERT INTO `clientes` (`ID`, `Nome`, `Email`, `Telefone`) VALUES
(2, 'Maria Souza', 'maria@example.com', '987654321'),
(3, 'Pedro Santos', 'pedro@example.com', '654987321'),
(4, 'Ana Oliveira', 'ana@example.com', '456123789'),
(5, 'Carlos Pereira', 'carlos@example.com', '789654123'),
(6, 'Juliana Martins', 'juliana@example.com', '321789654'),
(7, 'Lucas Almeida', 'lucas@example.com', '456321987'),
(8, 'Fernanda Lima', 'fernanda@example.com', '987321654'),
(9, 'Roberto Costa', 'roberto@example.com', '321456987'),
(10, 'Amanda Ferreira', 'amanda@example.com', '654321789');

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `clientesativos`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `clientesativos` (
`ID` int(11)
,`Nome` varchar(100)
,`Email` varchar(100)
,`Telefone` varchar(20)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `clientesmaispedidos`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `clientesmaispedidos` (
`ClienteID` int(11)
,`NumPedidos` bigint(21)
);

-- --------------------------------------------------------

--
-- Estrutura da tabela `detalhespedido`
--

CREATE TABLE `detalhespedido` (
  `ID` int(11) NOT NULL,
  `PedidoID` int(11) DEFAULT NULL,
  `ProdutoID` int(11) DEFAULT NULL,
  `Quantidade` int(11) DEFAULT NULL,
  `PrecoUnitario` decimal(10,2) DEFAULT NULL,
  `Subtotal` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `detalhespedido`
--

INSERT INTO `detalhespedido` (`ID`, `PedidoID`, `ProdutoID`, `Quantidade`, `PrecoUnitario`, `Subtotal`) VALUES
(2, 2, 2, 2, 39.98, 79.96),
(3, 3, 3, 3, 5.99, 17.97),
(4, 4, 4, 1, 29.99, 29.99),
(5, 5, 5, 1, 15.99, 15.99),
(6, 6, 6, 2, 9.99, 19.98),
(7, 7, 7, 1, 12.99, 12.99),
(8, 8, 8, 1, 7.99, 7.99),
(9, 9, 9, 2, 17.99, 35.98),
(10, 10, 10, 1, 299.99, 299.99);

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `detalhespedidocomtotal`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `detalhespedidocomtotal` (
`ID` int(11)
,`PedidoID` int(11)
,`ProdutoID` int(11)
,`Quantidade` int(11)
,`PrecoUnitario` decimal(10,2)
,`Subtotal` decimal(10,2)
,`Total` decimal(20,2)
);

-- --------------------------------------------------------

--
-- Estrutura da tabela `pedidos`
--

CREATE TABLE `pedidos` (
  `ID` int(11) NOT NULL,
  `ClienteID` int(11) DEFAULT NULL,
  `DataPedido` date DEFAULT NULL,
  `ValorTotal` decimal(10,2) DEFAULT NULL,
  `Status` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `pedidos`
--

INSERT INTO `pedidos` (`ID`, `ClienteID`, `DataPedido`, `ValorTotal`, `Status`) VALUES
(2, 2, '2024-05-12', 159.99, 'Entregue'),
(3, 3, '2024-05-11', 49.99, 'Entregue'),
(4, 4, '2024-05-10', 79.99, 'Em Processamento'),
(5, 5, '2024-05-09', 299.99, 'Enviado'),
(6, 6, '2024-05-08', 79.99, 'Entregue'),
(7, 7, '2024-05-07', 149.99, 'Em Processamento'),
(8, 8, '2024-05-06', 199.99, 'Em Processamento'),
(9, 9, '2024-05-05', 99.99, 'Enviado'),
(10, 10, '2024-05-04', 399.99, 'Em Processamento');

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `pedidosporcliente`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `pedidosporcliente` (
`Cliente` varchar(100)
,`NumPedidos` bigint(21)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `pedidosporstatus`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `pedidosporstatus` (
`Status` varchar(50)
,`NumPedidos` bigint(21)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `pedidosrecentes`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `pedidosrecentes` (
`ID` int(11)
,`ClienteID` int(11)
,`DataPedido` date
,`ValorTotal` decimal(10,2)
,`Status` varchar(50)
);

-- --------------------------------------------------------

--
-- Estrutura da tabela `produtos`
--

CREATE TABLE `produtos` (
  `ID` int(11) NOT NULL,
  `Nome` varchar(100) DEFAULT NULL,
  `Preco` decimal(10,2) DEFAULT NULL,
  `Estoque` int(11) DEFAULT NULL,
  `CategoriaID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `produtos`
--

INSERT INTO `produtos` (`ID`, `Nome`, `Preco`, `Estoque`, `CategoriaID`) VALUES
(2, 'Camisola', 19.99, 100, 2),
(4, 'Vaso Decorativo', 29.99, 30, 4),
(5, 'Harry Potter e a Pedra Filosofal', 15.99, 80, 5),
(6, 'Batom', 9.99, 50, 6),
(7, 'Puzzle', 12.99, 40, 7),
(8, 'Martelo', 7.99, 20, 8),
(9, 'Bola de Futebol', 17.99, 60, 9),
(10, 'Xbox One', 299.99, 10, 10);

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `produtosdisponiveis`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `produtosdisponiveis` (
`ID` int(11)
,`Nome` varchar(100)
,`Preco` decimal(10,2)
,`Estoque` int(11)
,`CategoriaID` int(11)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `produtosmaisvendidos`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `produtosmaisvendidos` (
`ProdutoID` int(11)
,`TotalVendido` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `produtosporcategoria`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `produtosporcategoria` (
`Categoria` varchar(100)
,`Produto` varchar(100)
,`Preco` decimal(10,2)
);

-- --------------------------------------------------------

--
-- Estrutura stand-in para vista `vendaspordia`
-- (Veja abaixo para a view atual)
--
CREATE TABLE `vendaspordia` (
`DataPedido` date
,`ValorTotal` decimal(32,2)
);

-- --------------------------------------------------------

--
-- Estrutura para vista `clientesativos`
--
DROP TABLE IF EXISTS `clientesativos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `clientesativos`  AS SELECT `clientes`.`ID` AS `ID`, `clientes`.`Nome` AS `Nome`, `clientes`.`Email` AS `Email`, `clientes`.`Telefone` AS `Telefone` FROM `clientes` WHERE `clientes`.`ID` in (select distinct `pedidos`.`ClienteID` from `pedidos`) ;

-- --------------------------------------------------------

--
-- Estrutura para vista `clientesmaispedidos`
--
DROP TABLE IF EXISTS `clientesmaispedidos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `clientesmaispedidos`  AS SELECT `pedidos`.`ClienteID` AS `ClienteID`, count(`pedidos`.`ID`) AS `NumPedidos` FROM `pedidos` GROUP BY `pedidos`.`ClienteID` ORDER BY count(`pedidos`.`ID`) DESC LIMIT 0, 10 ;

-- --------------------------------------------------------

--
-- Estrutura para vista `detalhespedidocomtotal`
--
DROP TABLE IF EXISTS `detalhespedidocomtotal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `detalhespedidocomtotal`  AS SELECT `dp`.`ID` AS `ID`, `dp`.`PedidoID` AS `PedidoID`, `dp`.`ProdutoID` AS `ProdutoID`, `dp`.`Quantidade` AS `Quantidade`, `dp`.`PrecoUnitario` AS `PrecoUnitario`, `dp`.`Subtotal` AS `Subtotal`, `dp`.`Quantidade`* `dp`.`PrecoUnitario` AS `Total` FROM `detalhespedido` AS `dp` ;

-- --------------------------------------------------------

--
-- Estrutura para vista `pedidosporcliente`
--
DROP TABLE IF EXISTS `pedidosporcliente`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `pedidosporcliente`  AS SELECT `c`.`Nome` AS `Cliente`, count(`p`.`ID`) AS `NumPedidos` FROM (`pedidos` `p` join `clientes` `c` on(`p`.`ClienteID` = `c`.`ID`)) GROUP BY `c`.`Nome` ;

-- --------------------------------------------------------

--
-- Estrutura para vista `pedidosporstatus`
--
DROP TABLE IF EXISTS `pedidosporstatus`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `pedidosporstatus`  AS SELECT `pedidos`.`Status` AS `Status`, count(`pedidos`.`ID`) AS `NumPedidos` FROM `pedidos` GROUP BY `pedidos`.`Status` ;

-- --------------------------------------------------------

--
-- Estrutura para vista `pedidosrecentes`
--
DROP TABLE IF EXISTS `pedidosrecentes`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `pedidosrecentes`  AS SELECT `pedidos`.`ID` AS `ID`, `pedidos`.`ClienteID` AS `ClienteID`, `pedidos`.`DataPedido` AS `DataPedido`, `pedidos`.`ValorTotal` AS `ValorTotal`, `pedidos`.`Status` AS `Status` FROM `pedidos` WHERE `pedidos`.`DataPedido` >= current_timestamp() - interval 7 day ;

-- --------------------------------------------------------

--
-- Estrutura para vista `produtosdisponiveis`
--
DROP TABLE IF EXISTS `produtosdisponiveis`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `produtosdisponiveis`  AS SELECT `produtos`.`ID` AS `ID`, `produtos`.`Nome` AS `Nome`, `produtos`.`Preco` AS `Preco`, `produtos`.`Estoque` AS `Estoque`, `produtos`.`CategoriaID` AS `CategoriaID` FROM `produtos` WHERE `produtos`.`Estoque` > 0 ;

-- --------------------------------------------------------

--
-- Estrutura para vista `produtosmaisvendidos`
--
DROP TABLE IF EXISTS `produtosmaisvendidos`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `produtosmaisvendidos`  AS SELECT `detalhespedido`.`ProdutoID` AS `ProdutoID`, sum(`detalhespedido`.`Quantidade`) AS `TotalVendido` FROM `detalhespedido` GROUP BY `detalhespedido`.`ProdutoID` ORDER BY sum(`detalhespedido`.`Quantidade`) DESC LIMIT 0, 10 ;

-- --------------------------------------------------------

--
-- Estrutura para vista `produtosporcategoria`
--
DROP TABLE IF EXISTS `produtosporcategoria`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `produtosporcategoria`  AS SELECT `c`.`Nome` AS `Categoria`, `p`.`Nome` AS `Produto`, `p`.`Preco` AS `Preco` FROM (`produtos` `p` join `categorias` `c` on(`p`.`CategoriaID` = `c`.`ID`)) ;

-- --------------------------------------------------------

--
-- Estrutura para vista `vendaspordia`
--
DROP TABLE IF EXISTS `vendaspordia`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `vendaspordia`  AS SELECT `pedidos`.`DataPedido` AS `DataPedido`, sum(`pedidos`.`ValorTotal`) AS `ValorTotal` FROM `pedidos` GROUP BY `pedidos`.`DataPedido` ;

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `categorias`
--
ALTER TABLE `categorias`
  ADD PRIMARY KEY (`ID`);

--
-- Índices para tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`ID`);

--
-- Índices para tabela `detalhespedido`
--
ALTER TABLE `detalhespedido`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_pedido` (`PedidoID`),
  ADD KEY `fk_produto` (`ProdutoID`);

--
-- Índices para tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_cliente` (`ClienteID`);

--
-- Índices para tabela `produtos`
--
ALTER TABLE `produtos`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `fk_categoria` (`CategoriaID`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `categorias`
--
ALTER TABLE `categorias`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `clientes`
--
ALTER TABLE `clientes`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `detalhespedido`
--
ALTER TABLE `detalhespedido`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `pedidos`
--
ALTER TABLE `pedidos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `produtos`
--
ALTER TABLE `produtos`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `detalhespedido`
--
ALTER TABLE `detalhespedido`
  ADD CONSTRAINT `detalhespedido_ibfk_1` FOREIGN KEY (`PedidoID`) REFERENCES `pedidos` (`ID`),
  ADD CONSTRAINT `detalhespedido_ibfk_2` FOREIGN KEY (`ProdutoID`) REFERENCES `produtos` (`ID`),
  ADD CONSTRAINT `fk_pedido` FOREIGN KEY (`PedidoID`) REFERENCES `pedidos` (`ID`),
  ADD CONSTRAINT `fk_produto` FOREIGN KEY (`ProdutoID`) REFERENCES `produtos` (`ID`);

--
-- Limitadores para a tabela `pedidos`
--
ALTER TABLE `pedidos`
  ADD CONSTRAINT `fk_cliente` FOREIGN KEY (`ClienteID`) REFERENCES `clientes` (`ID`),
  ADD CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`ClienteID`) REFERENCES `clientes` (`ID`);

--
-- Limitadores para a tabela `produtos`
--
ALTER TABLE `produtos`
  ADD CONSTRAINT `fk_categoria` FOREIGN KEY (`CategoriaID`) REFERENCES `categorias` (`ID`),
  ADD CONSTRAINT `produtos_ibfk_1` FOREIGN KEY (`CategoriaID`) REFERENCES `categorias` (`ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
