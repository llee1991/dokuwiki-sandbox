<?php
if(!defined('DOKU_INC')) die();
if(!defined('DOKU_PLUGIN')) define('DOKU_PLUGIN',DOKU_INC.'lib/plugins/');
require_once(DOKU_PLUGIN.'syntax.php');

class syntax_plugin_reqtable extends DokuWiki_Syntax_Plugin {

    function getType() { return 'substition'; }
    function getAllowedTypes() { return array('substition'); }
    function getSort() { return 158; }

    function connectTo($mode) {
        $this->Lexer->addSpecialPattern('~~REQTABLE:(\w+:?\w*)~~', $mode, 'plugin_reqtable');
    }

    function handle($match, $state, $pos, Doku_Handler $handler) {
        return array(0, $match[1]);
    }

    function render($format, Doku_Renderer $renderer, $data) {
        if ($format != 'xhtml') return;
        $ns = $data[1];
        $pages = p_getidlist($ns);
        if (empty($pages)) return;
        $renderer->doc .= '<table><tr><th>ID</th><th>Modified</th><th>Author</th></tr>';
        foreach ($pages as $id) {
            $meta = p_get_metadata($id);
            $renderer->doc .= '<tr><td><a href="' . wl($id) . '">' . $id . '</a></td>'
                . '<td>' . d_format($meta['lastmod']['date']) . '</td>'
                . '<td>' . ($meta['creator'] ?: '--') . '</td></tr>';
        }
        $renderer->doc .= '</table>';
    }
}
