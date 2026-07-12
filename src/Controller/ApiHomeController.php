<?php

namespace App\Controller;

use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

final class ApiHomeController extends AbstractController
{
    #[Route('/api', name: 'app_api_home', methods: ['GET'])]
    public function index(): Response
    {
        return new Response('// TODO: implement me');
    }
}
