-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 17-Abr-2024 às 17:56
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
-- Banco de dados: `rsi`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `clientes`
--

CREATE TABLE `clientes` (
  `ID` int(5) NOT NULL,
  `Nome` varchar(50) NOT NULL,
  `Sobrenome` varchar(50) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Endereço` varchar(100) NOT NULL,
  `Cidade` varchar(50) NOT NULL,
  `Distrito` varchar(50) NOT NULL,
  `CEP` varchar(100) NOT NULL,
  `Idade` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Extraindo dados da tabela `clientes`
--

INSERT INTO `clientes` (`ID`, `Nome`, `Sobrenome`, `Email`, `Endereço`, `Cidade`, `Distrito`, `CEP`, `Idade`) VALUES
(0, '', '', '', '', '', '', '', 0),
(11111, 'Pedro', 'Santos', 'pedro.santos@gmail.com', 'Rua Dr. Pedro', 'Porto', 'Porto', '4200-600', 18),
(12345, 'Inês', 'Gomes', 'ines.gomes@hotmail.com', 'Rua das Palmeiras', 'Funchal', 'Madeira', '9000-100', 22),
(22222, 'Ana', 'Silva', 'ana.silva@hotmail.com', 'Avenida Central', 'Lisboa', 'Lisboa', '1000-200', 24),
(33333, 'Miguel', 'Fernandes', 'miguel.fernandes@yahoo.com', 'Rua da Paz', 'Faro', 'Algarve', '8000-001', 55),
(44444, 'Carla', 'Oliveira', 'carla.oliveira@gmail.com', 'Travessa das Flores', 'Braga', 'Braga', '4700-300', 34),
(55555, 'Rui', 'Pereira', 'rui.pereira@outlook.com', 'Rua dos Jardins', 'Coimbra', 'Coimbra', '3000-150', 55),
(66666, 'Sofia', 'Costa', 'sofia.costa@gmail.com', 'Avenida Principal', 'Portimão', 'Algarve', '8500-500', 25),
(77777, 'João', 'Martins', 'joao.martins@hotmail.com', 'Praça da Liberdade', 'Porto', 'Porto', '4050-501', 65),
(88888, 'Maria', 'Rodrigues', 'maria.rodrigues@yahoo.com', 'Rua das Flores', 'Évora', 'Évora', '7000-500', 22),
(99999, 'António', 'Lopes', 'antonio.lopes@gmail.com', 'Avenida da República', 'Lisboa', 'Lisboa', '1050-001', 25);

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
