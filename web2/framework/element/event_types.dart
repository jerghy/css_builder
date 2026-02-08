class EventType {
  static const String click = 'click';
  static const String dblclick = 'dblclick';
  static const String mousedown = 'mousedown';
  static const String mouseup = 'mouseup';
  static const String mousemove = 'mousemove';
  static const String mouseover = 'mouseover';
  static const String mouseout = 'mouseout';
  static const String mouseenter = 'mouseenter';
  static const String mouseleave = 'mouseleave';
  
  static const String keydown = 'keydown';
  static const String keyup = 'keyup';
  static const String keypress = 'keypress';
  
  static const String focus = 'focus';
  static const String blur = 'blur';
  static const String focusin = 'focusin';
  static const String focusout = 'focusout';
  
  static const String input = 'input';
  static const String change = 'change';
  static const String submit = 'submit';
  static const String reset = 'reset';
  
  static const String load = 'load';
  static const String unload = 'unload';
  static const String beforeunload = 'beforeunload';
  static const String resize = 'resize';
  static const String scroll = 'scroll';
  
  static const String touchstart = 'touchstart';
  static const String touchmove = 'touchmove';
  static const String touchend = 'touchend';
  static const String touchcancel = 'touchcancel';
  
  static const String drag = 'drag';
  static const String dragstart = 'dragstart';
  static const String dragend = 'dragend';
  static const String dragenter = 'dragenter';
  static const String dragover = 'dragover';
  static const String dragleave = 'dragleave';
  static const String drop = 'drop';
  
  static const String copy = 'copy';
  static const String cut = 'cut';
  static const String paste = 'paste';
  
  static const String contextmenu = 'contextmenu';
  static const String select = 'select';
  static const String error = 'error';
  static const String abort = 'abort';
  
  static const String animationstart = 'animationstart';
  static const String animationend = 'animationend';
  static const String animationiteration = 'animationiteration';
  
  static const String transitionstart = 'transitionstart';
  static const String transitionend = 'transitionend';
  static const String transitionrun = 'transitionrun';
  static const String transitioncancel = 'transitioncancel';
  
  static const String pointerdown = 'pointerdown';
  static const String pointerup = 'pointerup';
  static const String pointermove = 'pointermove';
  static const String pointerover = 'pointerover';
  static const String pointerout = 'pointerout';
  static const String pointerenter = 'pointerenter';
  static const String pointerleave = 'pointerleave';
  static const String pointercancel = 'pointercancel';
  
  static const String invalid = 'invalid';
  static const String search = 'search';
  
  static const String play = 'play';
  static const String pause = 'pause';
  static const String ended = 'ended';
  static const String volumechange = 'volumechange';
  static const String timeupdate = 'timeupdate';
  static const String seeking = 'seeking';
  static const String seeked = 'seeked';
  static const String waiting = 'waiting';
  static const String canplay = 'canplay';
  static const String canplaythrough = 'canplaythrough';
  static const String durationchange = 'durationchange';
  static const String loadeddata = 'loadeddata';
  static const String loadedmetadata = 'loadedmetadata';
  static const String loadstart = 'loadstart';
  static const String progress = 'progress';
  static const String ratechange = 'ratechange';
  static const String stalled = 'stalled';
  static const String suspend = 'suspend';
  
  static const String hashchange = 'hashchange';
  static const String popstate = 'popstate';
  static const String pageshow = 'pageshow';
  static const String pagehide = 'pagehide';
  static const String online = 'online';
  static const String offline = 'offline';
  
  static const String storage = 'storage';
  
  static const String message = 'message';
  static const String messageerror = 'messageerror';
  
  static String custom(String name) => name;
}
