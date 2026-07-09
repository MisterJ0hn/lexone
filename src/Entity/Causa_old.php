<?php

namespace App\Entity;

use App\Repository\CausaRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\ORM\Mapping as ORM;

/**
 * @ORM\Entity(repositoryClass=CausaRepository::class)
 */
class Causa
{
    /**
     * @ORM\Id
     * @ORM\GeneratedValue
     * @ORM\Column(type="integer")
     */
    private $id;

    
    /**
     * @ORM\ManyToOne(targetEntity=MateriaEstrategia::class)
     * @ORM\JoinColumn(nullable=true)
     */
    private $materiaEstrategia;

    /**
     * @ORM\ManyToOne(targetEntity=JuzgadoCuenta::class)
     * @ORM\JoinColumn(nullable=true)
     */
    private $juzgadoCuenta;

    /**
     * @ORM\Column(type="string", length=255, nullable=true)
     */
    private $id_causa;

    /**
     * @ORM\Column(type="string", length=255)
     */
    private $causaNombre;

    /**
     * @ORM\ManyToOne(targetEntity=Agenda::class, inversedBy="causas")
     * @ORM\JoinColumn(nullable=false)
     */
    private $agenda;

    /**
     * @ORM\OneToMany(targetEntity=LineaTiempoTerminada::class, mappedBy="causa")
     */
    private $lineaTiempoTerminadas;

    /**
     * @ORM\Column(type="boolean", nullable=true)
     */
    private $estado;

    /**
     * @ORM\ManyToOne(targetEntity=ContratoAnexo::class, inversedBy="causas")
     */
    private $anexo;

   

    /**
     * @ORM\OneToMany(targetEntity=CausaObservacion::class, mappedBy="causa")
     */
    private $causaObservacions;

    /**
     * @ORM\Column(type="datetime", nullable=true)
     */
    private $fechaUltimoIngreso;

    public function __construct()
    {
        $this->lineaTiempoTerminadas = new ArrayCollection();
        
        $this->causaObservacions = new ArrayCollection();
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getMateriaEstrategia(): ?MateriaEstrategia
    {
        return $this->materiaEstrategia;
    }

    public function setMateriaEstrategia(?MateriaEstrategia $materiaEstrategia): self
    {
        $this->materiaEstrategia = $materiaEstrategia;

        return $this;
    }

    public function getJuzgadoCuenta(): ?JuzgadoCuenta
    {
        return $this->juzgadoCuenta;
    }

    public function setJuzgadoCuenta(?JuzgadoCuenta $juzgadoCuenta): self
    {
        $this->juzgadoCuenta = $juzgadoCuenta;

        return $this;
    }

    public function getIdCausa(): ?string
    {
        return $this->id_causa;
    }

    public function setIdCausa(?string $id_causa): self
    {
        $this->id_causa = $id_causa;

        return $this;
    }

    public function getCausaNombre(): ?string
    {
        return $this->causaNombre;
    }

    public function setCausaNombre(string $causaNombre): self
    {
        $this->causaNombre = $causaNombre;

        return $this;
    }

    public function getAgenda(): ?Agenda
    {
        return $this->agenda;
    }

    public function setAgenda(?Agenda $agenda): self
    {
        $this->agenda = $agenda;

        return $this;
    }

    /**
     * @return Collection<int, LineaTiempoTerminada>
     */
    public function getLineaTiempoTerminadas(): Collection
    {
        return $this->lineaTiempoTerminadas;
    }

    public function addLineaTiempoTerminada(LineaTiempoTerminada $lineaTiempoTerminada): self
    {
        if (!$this->lineaTiempoTerminadas->contains($lineaTiempoTerminada)) {
            $this->lineaTiempoTerminadas[] = $lineaTiempoTerminada;
            $lineaTiempoTerminada->setCausa($this);
        }

        return $this;
    }

    public function removeLineaTiempoTerminada(LineaTiempoTerminada $lineaTiempoTerminada): self
    {
        if ($this->lineaTiempoTerminadas->removeElement($lineaTiempoTerminada)) {
            // set the owning side to null (unless already changed)
            if ($lineaTiempoTerminada->getCausa() === $this) {
                $lineaTiempoTerminada->setCausa(null);
            }
        }

        return $this;
    }

    public function getEstado(): ?bool
    {
        return $this->estado;
    }

    public function setEstado(?bool $estado): self
    {
        $this->estado = $estado;

        return $this;
    }

    public function getAnexo(): ?ContratoAnexo
    {
        return $this->anexo;
    }

    public function setAnexo(?ContratoAnexo $anexo): self
    {
        $this->anexo = $anexo;

        return $this;
    }


    /**
     * @return Collection|CausaObservacion[]
     */
    public function getCausaObservacions(): Collection
    {
        return $this->causaObservacions;
    }

    public function addCausaObservacion(CausaObservacion $causaObservacion): self
    {
        if (!$this->causaObservacions->contains($causaObservacion)) {
            $this->causaObservacions[] = $causaObservacion;
            $causaObservacion->setCausa($this);
        }

        return $this;
    }

    public function removeCausaObservacion(CausaObservacion $causaObservacion): self
    {
        if ($this->causaObservacions->removeElement($causaObservacion)) {
            // set the owning side to null (unless already changed)
            if ($causaObservacion->getCausa() === $this) {
                $causaObservacion->setCausa(null);
            }
        }

        return $this;
    }

    public function getFechaUltimoIngreso(): ?\DateTimeInterface
    {
        return $this->fechaUltimoIngreso;
    }

    public function setFechaUltimoIngreso(?\DateTimeInterface $fechaUltimoIngreso): self
    {
        $this->fechaUltimoIngreso = $fechaUltimoIngreso;

        return $this;
    }
}
