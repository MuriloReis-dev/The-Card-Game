/// @description Encontra a primeira instância de um objeto onde uma propriedade tem um valor
/// @param obj Objeto da instância
/// @param property Propriedade a ser verificada
/// @param value Valor da propriedade
function get_inst_by_property(obj, property, value)
{
    var result = noone;

    with (obj)
    {
        if (variable_instance_get(id, property) == value)
        {
            result = id;
            break;
        }
    }

    return result;
}
