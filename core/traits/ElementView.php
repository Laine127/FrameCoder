<?php

namespace core\traits;


use support\View;
use Throwable;

trait ElementView
{
    public function view(array $vars = [])
    {


        $element = get_element();
        if ($element == '') {
            $element = explode('\\', get_called_class())[2];
        }
        $viewpath = base_path() . '/component/element/'
            . $element
            . (get_controller() == '' ? 'Index' : get_element()) . '/template/'
            . (!is_element() ? 'index' : get_action()) . '.php';

        return $this->render($viewpath, $vars);
    }

    /**
     * 重写渲染方法
     *
     * @param string $path
     * @param array $vars
     * @return void
     */
    private function  render(string $path, array $vars)
    {
        extract(array_merge(request()->_view_vars, $vars));
        ob_start();
        try {
            include $path;

            foreach ($vars as $key => $var) {
                unset($vars[$key]);
            }
        } catch (Throwable $e) {
            ob_end_clean();
            throw $e;
        }
        return ob_get_clean();
    }
}
