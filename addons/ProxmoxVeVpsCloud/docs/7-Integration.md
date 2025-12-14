Integracja służą do wstrzykiwania frameworka w określone strony w określonych warunkach.\
Przykładowo może wstrzyknąć na podstawie aktualnych parametrów GET/POSt, określić miejsce wstrzyknięcia itp.

### Implementacja

##### Cel
Dodanie buttona na stronę dodawania serwera

1. Utwórz klasę w katalogu `Integrations/Admin`  lub `Integrations/Client` która dziedziczy po `ModulesGarden\ProxmoxVeVpsCloud\Core\Hook\AbstractHookIntegrationController`

![image](uploads/3c50c43433270625e983da43cbe8739e/image.png)


```php

use ModulesGarden\ProxmoxVeVpsCloud\App\Http\Admin\Home;
use ModulesGarden\ProxmoxVeVpsCloud\Core\Hook\AbstractHookIntegrationController;
use ModulesGarden\ProxmoxVeVpsCloud\Core\Hook\Integration\Enums\IntegrationTypes;
use ModulesGarden\ProxmoxVeVpsCloud\Core\Hook\Integration\Integration;
use ModulesGarden\ProxmoxVeVpsCloud\Core\Hook\Integration\Models\ControllerCallback;
use ModulesGarden\ProxmoxVeVpsCloud\Core\Hook\Integration\Models\RelatedField;

class Sample extends AbstractHookIntegrationController
{
    public function __construct()
    {
        $this->setIntegration(
            (new Integration(new ControllerCallback(Home::class, 'test'), '#preAddForm'))
                ->requireFile('configservers')
                ->requireGetFields(['action' => 'manage'])
                ->setType(IntegrationTypes::Append)
                ->dependentOnFormField(new RelatedField("#addType", ["ProxmoxVeVpsCloud"]))
        );
    }
}
```

2. Stwórz klasę/kontroller który zwraca widok

```php
namespace ModulesGarden\ProxmoxVeVpsCloud\App\Http\Admin;

use ModulesGarden\ProxmoxVeVpsCloud\Components\Button\ButtonPrimary;
use ModulesGarden\ProxmoxVeVpsCloud\Core\Contracts\Controllers\AdminAreaInterface;
use ModulesGarden\ProxmoxVeVpsCloud\Core\Http\AbstractController;
use function ModulesGarden\ProxmoxVeVpsCloud\Core\Helper\viewIntegrationAddon;

class Home extends AbstractController implements AdminAreaInterface
{
    public function test()
    {
        return viewIntegrationAddon()
            ->addElement((new ButtonPrimary())->setTitle("Some integration button"));
    }
}
```

Dodana integracja:

![image](uploads/659dac7e1ab2a72a2316143c7b19be30/image.png)

Dodatkowe informacje:

`Integration::dependentOnFormField()` - to metoda która przyjmuje klasę `RelatedField($selectorZależnegoPola, [$wartości])` . Sprawia że nasza integracja pokazuje się tylko kiedy zależne pole wybrane selectorem przyjmuje jedną z zadeklarowanych wartości

