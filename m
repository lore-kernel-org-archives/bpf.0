Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796936118;
	b=X1MK+C8IYw1+RnLgTat06muV0Hvdp2xTZMoFZwwdTsCwyRgVX02L5TINmcSCLud2wOB+
	 Yzr+eJ+EN+vngSz1aoFsQy9UsC1bbNfi2JxqCRu34X3t1RmZrN3PG5MZavRO1QCz7V7YN
	 3YsALQIG8Lg9mzldqBrLrCzoavZbztwJYuJCSk6BQbY8xj7zl0eBGkix5581MR7caDC7W
	 s0EGxpUls8oNWHmyTy0kX3XeZOjAQTwE0GnwYGuOaR9+ZrA/K8U9NMGCAuTEz5BTsWf1/
	 iRT6B/KUPqYOjl+6SjvALXMahYMk7EQXnI0JyQ2/8lRTIW5u9wW227ytRMhCgSST7mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JiE7RnmSW+E1fv+OvHpGWenhT23LbGjiWzKWJISvXZc=;
	b=sv2uNeI/h4rxE/OwEiglSW9j/pG16fc0JhTdxNTYQe3BIatAUvYn/s/mVsjo54GzgJZi
	 IXPlyvgZA2S5DaNjP9uwb2JRar5me4rcbbT74m3KQMZcnpD+HLh7gxp1m0AZptCqYsAcX
	 EX+RTFysPaOg+u87ll5Khm0yl2FVk7RI8b9VGuWKS1d5N8KXH3liVTJxZT96nuUnIWiK3
	 rby306mYKAaUnLjwEEv0GP8TdkajecLnyolF/zVyV9n2U9QwWJDJ48C6Yo5UfND65raYZ
	 RDCAuL2fGtoOyGadmsIGF3xJxTET6RTpnNGnrx6V4GJTfW8v5UWKpiiBVJMm9C28mQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kaTbLToy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545E9606A327
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545E9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kaTbLToy
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba2a448540so3321a12.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:55:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796936117; cv=none;
        d=google.com; s=arc-20260327;
        b=rB1lJLqPMQphGy6Ma/XB2zmTga1pYdrZ4CogCO+kuF7D6GhSejX+fiuja8nU9j067h
         VawiFurN/o+56TkK1X7Y0mA500cLrJ05Zk8icUHwb3tzeI2zNU6C/dTOgSCghUk5p+KJ
         yQY00OAwRqJxcgTRovA1P+8UDTwei1Dn8f008W327F1ytT46ocDIvbDMfQ42323Kr5+D
         bxI+cxNgPDIQDlj2mY1yhnz4ZGagKOQLckgiQtWPX2eCZ3xUOkh4flw5nU7xcrRi+Uf2
         3WZponUl8ac3GzWUlnOsm3yP5BbDtABNfCsaj5MSUT1caW9CcwLEzF5eCc7RIn90+5kO
         jxwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JiE7RnmSW+E1fv+OvHpGWenhT23LbGjiWzKWJISvXZc=;
        fh=OZRt6XW19Z+EWEA1sLpc5ixo9PHwPyYvDQBQLRmglt4=;
        b=KKEMupdwrvRrFs5yExGng109QpTmwQ2P62Zjjf5x4908e/lyP25h6o1FGP1GBB18V1
         jN3BZDxt1O742wMGM+RMEpsvB/ukZHUEUfbn+XrqrR+4IttJUQXf+u0KDNVJKD+9+u+E
         cmUWuL2etZnZj2ltePDvMweZ35FItKE8UjtlKTOi3to6rEdyDuEZyPggsZXXaJlFSu04
         TWeWkN6bsFYBrcQ+VAngW7fJxz2nAqVSAmRviFSI5RcFNCAZYKuhR7vkLvdR5cbCfZtJ
         s6Jtd0W1jy7OSlhPAf3pz3VCI9MKQG2tRXLr7G05vA5vj9Ds6QOnQ9A8wCoXKkyN5e9r
         /pxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796936117; x=1797540917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JiE7RnmSW+E1fv+OvHpGWenhT23LbGjiWzKWJISvXZc=;
        b=kaTbLToyI4HcIqSyem106PUygRns/nIYOTgtqJzZEAHsfBdL2YtsEUxWHGmWevkjNI
         uZjLEhhFOwH4cfw7VVRzOM5IJxOGDvWQeXkZZr3McNSUX+9pjGo8FHk2+IBGjjhmUnL3
         WV+hKODuIvsbzgas0XoDpXZYeuJegErGJ8cmUQj9dXFXc5COTQciwanadVZY1LNdoA/9
         cxM71uqVww0CYxkZp7xtyzFfz2NgEtqlcGQAWUOVSkkHIOULbwEFXW0FsmzEPupA180r
         C7+IaIeK3+LTqyJTFMRODPCRQTiDboQQTGhQydxK1h9JGbi8eqO1OkCU/0XA2juj+PBv
         VCAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936117; x=1797540917;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JiE7RnmSW+E1fv+OvHpGWenhT23LbGjiWzKWJISvXZc=;
        b=SKVzb+LCtaHE10LIDaLLdyvhvxaC8aoNY8GlxBjIpVwpEdeEtHFMuOIdnsX1ChFGf7
         YB5MpVwE0dAX+x1h47Iyzwyz8ZxZE/BcKnHcfKAYiiJMEOVsPXDuXYuRehia6KzGS5/T
         RrXq38aROaxRoERxynGjchLDAPKqQgPXN4x2oxlKeZCfHM/GItQRZDnNDJW8AsdOQZgv
         sUfWrl7agEtql1s/A25iXItlTf+xB08TI+29yWYxrsF7sY0IC44NvjAHPD0QwlF+EYSV
         dcTABfIVcpil1mWAypimtE/HZF2cGS1PtV3gocx7AzuUFlQomTjGtpb8gamhB1tI3dxX
         9eSg==
X-Forwarded-Encrypted: i=1; AL+hErF4KokpmKQ2HZMmi2O54QuJ4CPPAZFW8E/4TvovDQFTGK5MkS1HL4bevUJUdhW9xcKSMVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0CqzS76qsiE6tAjfKCYx8SFW4MTqb+Io2ZJBgjDdmbrfdMF16
	pFn0EPyQGl91wqUOnrY+djWoM7PXzB8kZeSF0ETB2fagQsgZkleqjh5vXuvCoUbJy1JNvibHDTw
	cz/ggSKx+f9S841s6ZT7FxTyKMhdjsftcixrQq5B7
X-Gm-Gg: AZFdTZcgG1NbuDd9Qa5C3MON8Y9TpXDxwpW8ir6vM/+wZ2VSCng19qHG5xGKR8ueSrW
	GDJj0unCFd8b9wrfsle0JeyS6EYn6pauJRV5mWWkYv8+dOVntUZlINjKJ+6Ny4chY3unHVALueb
	0zpZkIOpK3BpCP6eqmlB4w75hTT/zKfv7LXNKuaoZ5R26/hskEg13ffZHbZWdr+tfnh2851aSHi
	wDUo07+WbepNJ7cTs80XfjWZ+o6Vak+RGtqetIglXqtEskwvApfwaubdryrV7gUvEtsjnnkKPwy
	FcxPH6pEVAlUhpTzylGhVLlz3RlBbVHHYTuvI5GQgtmA2Cnuu0/4JJS91BoIkNVYzHuU1As9c1r
	mbjfM+VzeAF1AnEiF+CkiygxS5EvNtBtvnZvlNrgqSD5JuMFtQKSvF6b85EHP+L5E/ZCSf8UOEI
	IfJecXZsYEzrmDHXvFBkm9n9L4TQTbltTE8bKSOcDa8Tg1D9Uf48+YZaTa8wj9VerYuWfM0w==
X-Received: by 2002:aa7:d805:0:b0:6bc:c257:ea5d with SMTP id
 4fb4d7f45d1cf-6c0122b7395mr67465a12.26.1796936116332; Thu, 10 Dec 2026
 12:55:16 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796769075.git.tavip@google.com> <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>
In-Reply-To: <008e670824d66680217e1954ac972706457b4a90.1796769075.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 12:55:04 -0800
X-Gm-Features: Aa3M54rkutxuACz8Sh9xdQhr_YxWdsNiYqfG1c0n-JUWXYh-0omuRaOvOZy3vjk
Message-ID: <CAHS8izOh0wim1w8Q+rUgcRxp=ko01VqQs8uzOFmepwOmAUeSNA@mail.gmail.com>
Subject: Re: [PATCH net v3 7/8] net: kunit: test unreadable net_iov GRO handling
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Narcisa Vasile <narcisav.kernel@gmail.com>, Stanislav Fomichev <sdf@fomichev.me>, 
	Kaiyuan Zhang <kaiyuanz@google.com>, David Ahern <dsahern@kernel.org>, 
	Ido Schimmel <idosch@nvidia.com>, John Fastabend <john.fastabend@gmail.com>, 
	Jakub Sitnicki <jakub@cloudflare.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	Sabrina Dubroca <sd@queasysnail.net>, Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 7:07=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Add KUnit regression tests in net_test covering unreadable net_iov skb
> handling in GRO:
>
> - napi_frags_skb() header-pull failure frees the skb cleanly without
>   crashing, caching a dirty skb, or leaking net_iov references.
> - napi_reuse_skb() returns the same cached skb with unreadable and
>   pp_recycle cleared for non-page_pool heads, and immediately recycles
>   skbs whose linear head is backed by a page_pool page instead of
>   reusing them.
> - skb_gro_receive() and skb_gro_receive_list() reject merging skbs with
>   mismatched readability even when both carry pp_recycle.
>
> Export skb_gro_receive() and skb_gro_receive_list() under
> EXPORT_SYMBOL_IF_KUNIT() so the tests build cleanly when
> CONFIG_NET_TEST=3Dm.
>
> Signed-off-by: Octavian Purdila <tavip@google.com>

Acked-by: Mina Almasry <almasrymina@google.com>


--=20
Thanks,
Mina
