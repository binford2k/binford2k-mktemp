notify { 'one':
  message => Deferred('mktemp::file', ['donkey']);
}

notify { 'two':
  message => Deferred('mktemp::file', ['balls']);
}

notify { 'three':
  message => Deferred('mktemp::file', ['donkey']);
}

notify { 'four':
  message => Deferred('mktemp::dir', ['donkey']);
}

notify { 'five':
  message => Deferred('mktemp::dir', ['balls']);
}

notify { 'six':
  message => Deferred('mktemp::dir', ['donkey']);
}

