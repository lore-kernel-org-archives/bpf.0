Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269601;
	b=OG9sSjSvfnuzKdxgnKrsfniVzaq/gs0b2YBJpvIBCQUqXCyJIl1Tu5e8bLqmw60nkQyG
	 C5mhf/0m7Qp3x8c5/ECVbCKqU7+af8sXKZOZZTscGb1zoSvRqarcwqXFIjOFXt6nMtf/0
	 vWQXeln4wJzPk2bURlIJckKP0+BlNgiDovlSR9DmgtBkXIBGBueaF5QAR4Nz9MaFUP7GI
	 6oZmiJckf+Mby6vfecN2WcywReATAa/iiIK7W2NL75aIQ4fhleRDZB10TUAz/uXk0rbrV
	 8lhbmhQV5F3QcjOxr7+2GbcfJPqn1ifHuPIAZ9QD1nDu4jTyV9OgdDISuly9IVkqy6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=DxSCYhwxlkcI/WexSMYK/Xrd2DgmE7O3kzAcZyIfTRA=;
	b=IR35U4gJWbqLgKM3Yh+TEV5dKwWQH6M+K6YDju35T7Dp44afaGIhkEA3HRBKPQffSybB
	 c5YVm6BAZV8MVvg+rCGpGB0iRrAykwWzlaKI+Tfi9eRrKZpFLaY6yTjZnKRTg1gcN3oFE
	 qn2tOywqFgd0uV8JMbDs9kESlRIXaSM+EaR4dRWcIHJWlpCveBSYz7yt8jdvjrm9hc8sN
	 1EyDJCeAYzlQlqsn6mTaRzptd/4WayqSk+FRUtcFJp0BdiKQ6SK+FyivnEfg80c7eT7op
	 znKkcxovgD11t0qFobHiS1/1kVxN/+bkJC5Pd8VjHM2G8A9U5oXmOKHnXjhw4w5+llQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T87diC0d;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86100606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 03:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86100606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T87diC0d
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so1937205585a.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 19:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796269600; x=1796874400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DxSCYhwxlkcI/WexSMYK/Xrd2DgmE7O3kzAcZyIfTRA=;
        b=T87diC0dPFlWd2+qTqRpXpO3sGdf0n/uwy5EJPqmh10jMla4gt9inP41DvCUq05RSB
         Vs7eIaqqNrOVYzNq4EkbxeFU2Zgczg15bT3LyQdtTWOdP+nZd2NZ7lgliIHs9lSc4snG
         Ugun5jmgIRY/S1V0I2pvf2ZPKcddqfvqCHainpXxDZzaebCk3p+doA8IUq2MARjkSblS
         IQKAd7s9ipSkQ8NX3ErNry5BD3HTJKzrON4EBcNtflbzrfrzjA3Uuof+qlg85FdVzG43
         figOPXPe5+ZOZIDRcXO/GXqtWQcPo52NYJ59t/ppogpSWmTezJ5Zt1AGEEIwa1ZP5Bbo
         UPzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269600; x=1796874400;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DxSCYhwxlkcI/WexSMYK/Xrd2DgmE7O3kzAcZyIfTRA=;
        b=EdJCxmoLSqEhYJOZHKYLCkPoWW8ONcVNiCq911AikKO5plnOKFU4u1W+gJKOJSJpew
         9xh38LDvff2RX+WIXpbObABVJT2Fqt2H87+7mYa6mV2qRuaDnNX+iHDpjFM1qYz0kIre
         y6uuk7hRBparWIexifRzoG60dbHIAtmBNLDURVie/pOKa99RZTfHeik0oCdbyVouYYxW
         O9h1GTUgy7EsyZsbZIcnqF09HHymHv7ufME5dX2L0P/rR806jAOEHCkdRLtuZpgXSi7p
         OeJopr3cSz4zVa+HFTVM//qQecA71ENbCDoaAN/UaLE0tekhN0JYelR2bGnczd9VMLCI
         o6Xw==
X-Forwarded-Encrypted: i=1; AL+hErEdcsuCg15kbymyBdAahOg6EqycKKn7sKykb18Tk4Ik6AU5X0PjRszV3CyOB5zz32atcqk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ibDA/GVXfKqO6iGgliFlb9sRa10JzaccWAhLZ52ll7V3gLVJ1
	7s+hJkuzfLPdc/4921DOiLWBa4F6+0By7f9W2SSYnW9iV/mt0bzZienfYw2IXX4Grw8OcTS/YkQ
	+4TeDaIOSsA==
X-Received: from qkntr5.prod.google.com ([2002:a05:620a:2d85:b0:94a:4bc5:570d])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:4621:b0:93c:6e1d:96af
 with SMTP id af79cd13be357-949bab31cb8mr8420103185a.49.1796269600330; Wed, 02
 Dec 2026 19:46:40 -0800 (PST)
Date: Wed, 02 Dec 2026 22:46:39 -0500
In-Reply-To: <20261127055334.3156389-1-bjorn@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261127055334.3156389-1-bjorn@kernel.org>
Message-ID: <willemb.2b81c6519c59b@google.com>
Subject: Re: [PATCH net-next] eth: fbnic: Support XDP redirect
From: willemb@google.com
To: "=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>, Alexander Duyck <alexanderduyck@fb.com>, 
	Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: "=?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=" <bjorn@kernel.org>, kernel-team@meta.com, 
	Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>, 
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Daniel Zahka <daniel.zahka@gmail.com>, 
	"Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>, Mohsin Bashir <hmohsin@meta.com>, 
	Breno Leitao <leitao@debian.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

QmrDtnJuIFTDtnBlbCB3cm90ZToNCj4gZmJuaWMgdHJlYXRzIFhEUF9SRURJUkVDVCBhcyBhbiBp
bnZhbGlkIGFjdGlvbjogaXQgd2FybnMgYW5kIGRyb3BzIHRoZQ0KPiBwYWNrZXQsIHNvIHByb2dy
YW1zIG9uIGZibmljIGNhbm5vdCByZWRpcmVjdCB0byBkZXZtYXAsIGNwdW1hcCBvcg0KPiBBRl9Y
RFAgc29ja2V0cy4NCg0KPiBTdXBwb3J0IHRoZSB2ZXJkaWN0IGFuZCBhZHZlcnRpc2UgTkVUREVW
X1hEUF9BQ1RfUkVESVJFQ1QuIFRoZSBidWZmZXJzDQo+IG9mIGEgcmVkaXJlY3RlZCBwYWNrZXQg
Z28gdG8gdGhlIHRhcmdldCwgYW5kIGEgZmFpbGVkIHJlZGlyZWN0IGRyb3BzDQo+IHRoZSBwYWNr
ZXQgYXMgWERQX0FCT1JURUQgZG9lcy4gRWFjaCBSWCBxdWV1ZSBmbHVzaGVzIGl0cyByZWRpcmVj
dHMNCj4gb25jZSBwZXIgcG9sbC4NCg0KPiBUaGUgTkFQSSB2ZWN0b3IsIG5vdCBhIHZhcmlhYmxl
IG9mIHRoZSBSWCBsb29wLCBub3RlcyB0aGF0IGEgZmx1c2ggaXMNCj4gZHVlLCBhcyBvbmUgbW9y
ZSBsaXZlIHZhcmlhYmxlIGluIHRoYXQgbG9vcCBjb3N0cyBYRFBfRFJPUCBzaXgNCj4gaW5zdHJ1
Y3Rpb25zIHBlciBwYWNrZXQuDQoNCj4gU2lnbmVkLW9mZi1ieTogQmrDtnJuIFTDtnBlbCA8Ympv
cm5Aa2VybmVsLm9yZz4NCg0KTUVUQSBkcml2ZXIgb3duZXJzLCBQVEFMDQo=
