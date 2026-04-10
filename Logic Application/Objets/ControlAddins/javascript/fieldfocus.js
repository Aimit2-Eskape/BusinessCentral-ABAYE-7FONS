Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('Ready','');

function SetFocusOnField(fieldNo)
{      
    setTimeout(function() {
        try {
            const element = window.parent.document.querySelector(`[controlname^='${fieldNo}'] input`);        
            
            if (element) {
                element.focus();
                element.select();               
                       }
        } catch (error) {
            console.error('Erreur lors du focus:', error);        }
    }, 100);     
}