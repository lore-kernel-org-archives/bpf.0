Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797042247;
	b=orpnwt8E5aV5y+Z2VBBF02z2UvoCxJS2dDfQDeG9eivVhJcDc2eUz0hhi5CxvbvuvSD8
	 nNZuXDSUMXf/QbZL6DpM8XJLwUAAwClyrTVV3cpcchA73m6gT/UvjG2UGsGUvngwKmAXc
	 zGYqmoHdBrzectXfd5DKH/uA7r7batWhe12/z3Fa81drzK2cIovkFVHLxnVimkN2IR+ol
	 Q4et1Io2/KwY/y/aXtlOkUTrC3haRFuSRcNGoOqRkzh4qhgJn4uCkoswmfByBfgkqCX/9
	 FRu2IVKinx2Kox9L0ZZuJJSwThnGdmixEVhksSb9lKiGBXnXp2tMgxNkdRJGDlAnHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797042247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=SRpvkFJMUOGs1I5Uc1YqeDRvrc1HdQrcm7bOvXBJ9sc=;
	b=xskbAutbEW1J1LEVxDhmD5nWnPiBoBEK9JV62oZI3rtSeOl0FP+mfzXPgqnenFgxXVvI
	 u3KU6PuWF6yGjOOS0VOFfACTogNFbcLbUDnEF3LVk56a9Jz61RszJNCtty33VYhztz2f2
	 h2+34ftzR+2SrTB/RELtX5hwIoq6Sm4o7FuLIpJdpFxNXSusn83153e65z32B9SaOzZ6U
	 i5CO0L36DUUkIF1IOz8gtplgGHItvtOcQUhqhQaQ8xXdkbHohDrOVd59eu6SlESqbgSPY
	 /6hVi/3TuVN30ItkxrpiT60qO9qlcdRf0taNNEUyC/hX2XYv8xHDmjeeqv9QWEXb5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p01MHbi3;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D30606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 02:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p01MHbi3
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso835690b3a.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797042246; x=1797647046; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SRpvkFJMUOGs1I5Uc1YqeDRvrc1HdQrcm7bOvXBJ9sc=;
        b=p01MHbi3Cx1JSDP2eEJtHKCZRo6T/zPGca6rIw10h9KtJ0fRUAWKQHxZFvT6wxNEn7
         muGwnQaxrCjKJ1n1QgHw7J7TOTrEnYtR95IxPejnIu86W3xcVT7QNO7WVF3z7+MeUWZU
         9Q8faZcvwn9+gocgvcJugFpfOGksKKgkpQSYSnXSkUIsMcgES9zW6NPsr+qv40XrjPe5
         SPHy7dYJpBIpITGHcazVkrePXpsbMBJjjNts1tKoKbgRvoMx7Mdc4p3+5tCeAI/QNac8
         3+PJ3gNDPALw0x49qNtdBTlEKw/8BEBOvefl+5WNoxGXGpXp3cXXwlHNr3v58uxnNLEr
         EwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042246; x=1797647046;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SRpvkFJMUOGs1I5Uc1YqeDRvrc1HdQrcm7bOvXBJ9sc=;
        b=F9o/mlu640exoF8qny79U0qkw0P5yKqqUSARKsuc1DohrV/WcTHW8gq3oYxqwuYxj8
         ZBLFBik9w1xvxRlsTQaBJh9dYGmWUnDx2kSVhlModcEvAxQhgxNZ2lJa5M+Tkeq5b/zW
         0OKUUSx+DZnlE0teIuq7mJK9xSNGfxFwOi+2DD8Q1rVY3TSMnVwJA5uJxnTe+ROMVlro
         dSJvXZYxUp6bGWnRT+t/tSgE33Ld+jnwZKMUV1Mz7jdOiWpIyH8/9MmQWZ4P7Lv6gemh
         kW+Ltu2jKRrM0OJ+vB+eQjGArYi8bBYijHybF72y0Qeqh+wTFXw/7R7K58mdPyJe+fYX
         vQOw==
X-Forwarded-Encrypted: i=1; AL+hErH6iA3iAkiAlLgl3SXchJEkj7b9Mry/qadLkpKoa8PBo6lcR+JUcKQ8XHxl8EwexWLkSRA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBEW0GoTnhPND9xc/Z2+t2wVWGNWj+gvoiRMjSiJ/oxJVrre2/
	tgEPSRcQhjirv2PyXTbieltsuRvyudCv7rfxhhfI0+Ge7j/6lgNDPuqi
X-Gm-Gg: AZFdTZeHS4lHQIAguoxJqH9QL7EWEP7e0AUm6DjiDjG2wejDMJbrnxnk8EKDcnRyA1+
	vRd9wtWYzIQv68CfJJOfL6xjp/aL022WbtoMUQvLu4a8AZ9TwvWdxNASsN9OS5C1PdV2qdlOtZh
	nzRAXskxA4E8fIH8tDAYyAGFiyutbDRMYs8t7Hm/UpFAWWOv9kdFXA1wtduncrslmwcQHN5ASEI
	1DvxswGt3e3QemMEDQqrC34HC8ER0zGoQACIMKvfGsJmGCn/dlBUSV9SbsOh9A1PbfMDTJd0rMi
	FPouF7qSxxmsupzriG67vne6tlUuo/MAVwRXbrrbP560JQQ+kk9mg1b30xt218PepnTEytS3uwW
	zzBOPkIi3N9S6wo1u4kMWSpp0CFNFv2FKWsM9paz9dbHjwx434stSLhDCcV7+IaAB58WhhiWZ7c
	QAQDI1ucLMbcg9S5IvnAfKl8AT2qg5SebvYiQpjATx3S7uxfEvA7X1bNN+j2xoh++06MFCDFGZl
	OTBwElpsgHel3W6ymFqCRp84hPlMrjdOnXMOA2JdU44slZuxe7ICrAiMeZa4XPhD3eZA0ed037n
	FSawMIurqEXhE1LFa8f5ZIlD4PKb+u4sKLfo7gwYAqkWsAjn55gtqmMx7WIgR6c8L3Bs/DQwIZ7
	QofNOpijNbd79s3Lb0cgk3QlKs7yE0m57zA==
X-Received: by 2002:a17:90b:1fd0:b0:3b8:7384:e2c9 with SMTP id 98e67ed59e1d1-3b8e071eb0cmr437974a91.54.1797042246178;
        Fri, 11 Dec 2026 18:24:06 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm3861361a91.3.2026.12.11.18.24.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 18:24:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 02:24:05 +0000
Message-Id: <DNIEB6OZF3BR.10FIRPB11BCP2@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 00/15] bpf, xdp: multi-program XDP attachment
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <792a37f9-147c-4215-8b47-5b4480140304@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <DNI7XRXJC8DD.1YDP0NO26JNQQ@gmail.com> <792a37f9-147c-4215-8b47-5b4480140304@blackwall.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 02:58 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>    loop, members in dispatcher   9.0  13.4  22.1  31.1
>    v1 image                     10.8  14.3  21.8  29.6
>    image w/o redirect clear      9.0  10.9  15.2  19.0

Thanks for benchmarking it.
That's more or less what I expected.

> chain is freed when removing the wrapper fails. If you'd still rather
> start without the image, I can drop patches 4,5 and the snapshots and
> bring it back together with tcx/netkit.

Though it's faster I would start without the image,
only to avoid churn when it's adopted to run tcx/netkit later.
Then in one go one patch set will add image to xdp/tcx/netkit.
Does it make sense?

