// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CulturaLibano
 * @dev Registro de tecnicas de marinado acido y estabilidad de emulsiones sin huevo.
 * Serie: Sabores de Asia (#2)
 */
contract CulturaLibano {

    struct Plato {
        string nombre;
        string ingredientes;
        string preparacion;
        uint256 nivelAcidezMarinada;  // Intensidad citrica/vinagre (1-10)
        uint256 estabilidadEmulsion;  // Consistencia del Toum (1-100)
        bool usaTahiniAncestral;      // Base de sesamo molido a piedra
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public registroCulinario;
    uint256 public totalRegistros;
    address public owner;

    constructor() {
        owner = msg.sender;
        // Inauguramos con el Shawarma Libanes (Ingenieria del Marinado)
        registrarPlato(
            "Shawarma Libanes", 
            "Carne de cordero o pollo, siete especias, limon, vinagre, yogur.",
            "Marinado prolongado para ablandar fibras, asado vertical y corte en laminas finas.",
            9, 
            0, 
            false
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _ingredientes,
        string memory _preparacion,
        uint256 _acidez, 
        uint256 _estabilidad,
        bool _tahini
    ) public {
        require(bytes(_nombre).length > 0, "Nombre requerido");
        totalRegistros++;
        registroCulinario[totalRegistros] = Plato({
            nombre: _nombre,
            ingredientes: _ingredientes,
            preparacion: _preparacion,
            nivelAcidezMarinada: _acidez,
            estabilidadEmulsion: _estabilidad,
            usaTahiniAncestral: _tahini,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].likes++;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalRegistros, "ID invalido");
        registroCulinario[_id].dislikes++;
    }
}
