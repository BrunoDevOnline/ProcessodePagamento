<?php

    require("conexao.php");

    if(isset($_POST)){

        $email = $_POST["email"];
        $cpf_cnpj = $_POST["CPFouPJ"];
        $nome = $_POST["nome"];
        $tipo_pessoa = $_POST["sex"];
        $data_nasc = $_POST["DataNasc"];
    

        $query = "INSERT INTO clientes (nome, cpf_cnpj, email, tipo_pessoa, data_nasc) VALUES ($nome, $cpf_cnpj, $email, $tipo_pessoa, $data_nasc)"
    }
        