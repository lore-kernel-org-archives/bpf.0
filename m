Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811485;
	b=e7kAxtiv0Z3/m2qMBGXErY9vIVCbcx/M9LmndR/ygGYvdGMqH8QxTEaVgfRfJBxGllG9
	 DHQDkmT9WY7cqj2cbPb1xhVPgW/21sUjBBAXwLEGFQvYP7hXhgS/MHEga8atYc+NRfRkS
	 vGVbQU5kVr7D62zDE0zbUkrRgsGsXUOIaRiJOZGk6UIPecpagWQJJz3F1LAbDjhu2bwpr
	 YdoLcJ7UWsxoA3S4g+k2310i6JJLyVx7i75709I/0oFknj14FyKv6pmnLfqnr1vgXd7z3
	 NZEfFjzjTPQuTxJrodxXr2XnxmJzcr6pnhzUsUkDEA2qY8gPEmoBzxbclO9JwB6Yw1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+Kg2QebM4PPxmZCQeBBhKLoIrAQT4yL+aOwCe+1tRos=;
	b=kGVChgJQ0aZVDQ4jT2dzgvf5pira8rYD23KcZprHNIQqvhX/llPVMB2JRSCxhBPmgUhN
	 raEngaOIzW94iF+zy3b0yC49KCBdnL88fscYdsuUCFGwbFaThzhgG1UOlkKoYt0gnBrgR
	 OsVcUO9R0aMLQwXGsbkxOy5uYrfNXx/rjt7YKZDsb/Tq8xbJsNhBqf/rTdTDl/jylr7KB
	 6xYNHdZfZRPlNnGOlr1X4D+nj9FtCZAKQxIh4zUwjqFWfo6uWuVP0fk+hx9jbghF9lX7E
	 djcplrG1Bs1nhZVfZEwKYR1ORmaVlrsr/7eaXVKhbRXQD3Cw0Gx7RMABEKxWD7EOiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1wrEyLm;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D58606A683
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 13:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61D58606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1wrEyLm
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf4d6d11e4so2346525e9.2
        for <bpf@vger.kernel.org>; Fri, 01 Jan 2027 05:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798811484; x=1799416284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Kg2QebM4PPxmZCQeBBhKLoIrAQT4yL+aOwCe+1tRos=;
        b=g1wrEyLmIbVD3ZCntH/aVyVssGjyOlweSVOUQxcQa3kO6L8HAxCIW1RCKh/BcZ2XEj
         8LFxqr0KSm3g/7H16UlAWrf3rAy743LfDTjN1QCisBabODPTpj6Nwax65yctsgp5dXzt
         9cJ4IzlOFkeyoKF5tbD6gViaWjJWqnGNjRfU7f5C/CHSxQg3sxE0SL4Zz6HO+x28ChsF
         loBBJwkj2PjZsL8u/1yHxrLMvsejXc7DFy4CES0+YWBqWbTTPlU69gDwr3CZ7XNiyXKA
         h0Uxcofoi+fCfJg7RbN5G4P+J2JKPVkDt55/VpArK6NuizD/7CsaSovcjdbKeAZsorEi
         GyAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798811484; x=1799416284;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Kg2QebM4PPxmZCQeBBhKLoIrAQT4yL+aOwCe+1tRos=;
        b=NF+VZ6htJ3JG95Lopz25RULnfRgcsFviQ6gKrXKkOOBRdNpKXdx1knBAj5whjPjy9D
         2xfpUvccezCVlzHjV8KTZajV88erAhaOC1pffSE1uhYwBpiy8tQu3Rvt8nSi5HYyXx2T
         yAXLykl0Q25hLtUt6KXM9jx2YslxVO21ZKWh4AbNTEeat+uzbmJNp9GjYHPBJ8pSm57I
         BrxbjM9WE5G2H7Pu5qOqaJWZDMsKukaB256p+eUDOK319fyIiIAHlMRYukJEf5gQdIsq
         wO6HbuqvHf5a9gOTOU5dSA/jul6Z4fJYHVZ1JFIx0c7V90TAtpp8srEvxcPSPRyvBx53
         txrA==
X-Forwarded-Encrypted: i=1; AL+hErGJsBFy5oWJ8RaNaEz1YNpGkqTBxix2ZWJIb1YVt4KpIWDEpzQULUZum7KoM+6N8mzHBDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtp/cnXfdqn3YhlGKwfFzCS88qWMtLejMaGeJB9kGm4kpEgQqA
	J1x0VVjktqcIT8Ti8Frl8Y2E+Ajhmd8eS3II/r8TWxtejwJfenzgTqg5
X-Gm-Gg: AZFdTZfTZuXIZ7JKp8Bknmmxa56lhdWkapu6pCGEDVLSRrot8KaJzzwsgh/dTYHNbx/
	rEg6Q6KEfC321LsLLk9Qh4dQ7Zcs4ZmAABV7rx5yYxiRgWbRtkQ4XroUmOqBPKykhtMyInSUz5R
	w0rl6nPLdYzbeFpi7OiO+dJTHhPmEdsUA6/xvXckf7QE70j/PFYJHr2IBVodizgXLi6xcVb6UmJ
	FPedMCnJSQD2OwoFuYZfoBdorwisQ1YwlDPsrroAcreG/MKOtuU/fysdS41Ic16hdBfXX4e9b/y
	NmguTC9L0J9XQE3tz1VkxexO95R/flMGrTbMgoxYEDPnQ3MN4Hiy9yTNkbzRezti7k6loJLMHYM
	9y7riuVQUxrETOvB4XgNfxHbH9Gsaot5MV9Pt5qO+SLldCyfuf5mgqGNyoeZvA4nTrgzsG0esDf
	p0zq2Y90Ayv4PYov7EmRcK5dDPP+EYFrbr4nfs7VyetdiuEm/AO5CdjrCEhA7xoxnfMRMtyU+5n
	baouZPufZmmxwuAxTRsptcGS/d8URC/45HLSvN2Lm9ui38vz6RHf3W2oBJknv9tl4c42lLCGHwh
	+tocKb7mrI7vcO0PRptH5iytLc2KMXRlc4WWSnwBT8PjXipt
X-Received: by 2002:a05:600c:1390:b0:4bd:d632:42bc with SMTP id 5b1f17b1804b1-4bdd63245cemr475133965e9.17.1798811483648;
        Fri, 01 Jan 2027 05:51:23 -0800 (PST)
Received: from metepc ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1053155135e9.9.2027.01.01.05.51.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:51:23 -0800 (PST)
From: =?UTF-8?q?=C3=96mer=20Mete=20Kaya?= <omermetekaya0@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Stanislav Fomichev <sdf@fomichev.me>,
	Toshiaki Makita <makita.toshiaki@lab.ntt.co.jp>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net 0/2] net: clear stale skb metadata after XDP
Date: Fri,  1 Jan 2027 16:44:20 +0300
Message-ID: <20270101135056.525311-1-omermetekaya0@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An skb that already carries XDP metadata keeps the old length when an XDP
program moves the head or drops the metadata, because the length is only
set if there is metadata. tc programs and GRO then read unrelated headroom.
Fix native XDP on veth and generic XDP.

  veth: clear stale skb metadata after native XDP
  net: clear stale skb metadata after generic XDP

