/*****************************************************************
 * Archivo.......: server.js
 * Módulo........: web
 * Proyecto......: Terraform MEAN Stack
 * Autor.........: Carlos Hiram Culebro Mendez, Hugo Eloy Vargas Escorcia, Martin Ramirez Aboytes, Elizabeth Angulo Pizan
 * Curso.........: Maestría en DevOps - Herramientas DevOps - Ejercicio Grupal
 *
 * Última actualización:
 *   Julio 2026
 *****************************************************************/

const express = require("express");
const path = require("path");
const app = express();
const PORT = process.env.PORT || 3000;
const MONGODB_HOST = process.env.MONGODB_HOST || "No configurado";

/***************************************************************
 * Archivos estáticos
 ***************************************************************/
app.use(express.static(path.join(__dirname, "public")));

/***************************************************************
 * Endpoint Health
 ***************************************************************/
app.get("/health", (req, res) => {
    res.json({
        status: "UP",
        service: "Terraform MEAN Stack",
        mongodb_host: MONGODB_HOST,
        port: PORT,
        timestamp: new Date().toISOString()
    });
});

/***************************************************************
 * Variables para la vista
 ***************************************************************/
app.get("/config", (req, res) => {
    res.json({
        mongodb_host: MONGODB_HOST,
        port: PORT
    });
});

/***************************************************************
 * Inicio del servidor
 ***************************************************************/
app.listen(PORT, () => {
    console.log("=======================================");
    console.log("Terraform MEAN Stack");
    console.log("Servidor iniciado correctamente");
    console.log(`Puerto       : ${PORT}`);
    console.log(`MongoDB Host : ${MONGODB_HOST}`);
    console.log("=======================================");
});