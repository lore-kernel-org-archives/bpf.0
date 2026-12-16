Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383696;
	b=p0Cl52BoTJ9Y5uVaD+sNio6bzOG4EsY4fJSXYGqNP9LCw+Xivar/FOpFCK0kCHZo/POr
	 D7S8Qa3DaM+w34pL92/4S4IyRcFJkkKDN2NWIxOlCgQzEX0qFgPe1R+2miLUbKaEe1lyV
	 MJmhcRMdHucbvqGMGrtnctdwfKkz4Of8fx1jbUUwBAQbBue/hbpZq6q9geid+8ZMbNHkd
	 Rfuo9Weo/WsK5qHk+afWgNP3q2hzP7Cc5JYa4SbXeEWy8SFqPlMdMWuE5IkhOY5Qlhe1a
	 4KY1otqnqhVoieJIyR5SQ2qE8ZRiMYlC4F3XcUa60452oW1T11NcfWLI0thw90hEQEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383696;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Bxt5IPc+/XPAqI/hSeshiadpxhy8+jNArk3S9Ffazn0=;
	b=vWhol266Js+9kQ/buu1FJn1RTvq7BicZ4CUEQzBk90t2zEhXwAY+s+KtPkGEEihdRkc0
	 t85b/hAxbrUGNvps+ZOTlgJzJbHA7aimCVQg4u4qEbP8VBb0E+DcOlCNCFhdqcaV0aXL3
	 9L7KuHZ2C6F+FskRhiqc6n1uahP003LV/S0shDJfklE7AsS6eN+AjuT4V3TvdEuHatTW7
	 xW6vUk1FUqKv61jRfUxswRRfsh/o01TR076WeslZeHTRsj9efcywZx3PsfD5b40EBPWgC
	 cIJx8TgeJPlvl3pY0hY3WXd7J1zv9x4STvQYUf9OijRjQWXJIu1tbl1Irul5kG0+6lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FFD1606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 01:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FFD1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55f5a373d85so13094491cf.2
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:14:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383695; x=1797988495;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bxt5IPc+/XPAqI/hSeshiadpxhy8+jNArk3S9Ffazn0=;
        b=b8FoogHpunjY4zccwRPftkwzTaJa/DuGzJ3Wp8glTq3TA3Uxjmo4+tLthXXJ2YHoic
         30jHMM/4LKJPuiBKj+8x5j5OQRePjiG1W8b/7vSOOA/O8opmyVQ79ZcgvXt6Yv5WFQ65
         nR3khqrG32Lnjxf4RYlNowtOX13WIbrtb7jysbFN5Lq8Ew7TTfqyMig5+10XU3NH4CDH
         ErDNYaGvPU82jdFneGaKv/C5/3Bz4vHXS6UxAYBfxT4LBhqHnilQPFt6KA1xB7GoUNzK
         toYOGwGC3RHggEday4bqDklVB9SRG4aSCbpVe8izjCqsRtrY54Yg9pbjt8AnWbE3qaje
         LxrQ==
X-Gm-Message-State: AB4q+uFBa7lyE65RnFFyrXQ4lLs0Xz6eM23/RCDQNvVzR+FVOITHKEZE
	xwV/0kZlQZoQ3IHvFOWtbVKb0yeR7qSY31T9lk9/0CD9snt2N27c7PBb
X-Gm-Gg: AZFdTZcM5uxUFqsPJrv03Yku6wGVL8ThnalF2ZptfvZnFytwnemq+/ogPC7yBviR+lL
	xu2MF18t23JqaM4KiKYuUNagxuEP/4/77oxCyAHSSRnRrNR+7fb7+9GiYFl39D7gYDrZpxb3mvv
	lWNZq2j7oGPpT+0Ie8/dCV/wcXKOeG9g5FPs3hQ+ObyQcAbwQL/kcTH+bvNvHEh2RxO7roezVEm
	MUQQjc70ezs+5D3vYpMsGwxam0Dg0Nqm13RT0ydAdzuPuvwZ3dUEJZTMUonkBmEzjbiM3h+SQKG
	RoBgzGF3SzhEsq0EY8WL3PpaC7riZwtJz6L97gYXA7EbAHaLew7eF9TxTOPEcFVTGRkXtY4yQnQ
	I7s9McPxsUSh67cRXQwXn3XCp58t67ZX0NCmq+vc5t2QFHx3NjdH/xPcUAzYJG/6eZrqv/2Kdty
	ioiJpkXMlNlqFriWOdiG/z77+wpF3nVBfLbUiZm2Z2mDvy2HPGf+zIxTNvh/QtZmEY7b5CsMD0B
	wOFTBS+KVVOOGNvGgZiybqyq4oVUNXuFCCcVpimXTVqJkI6O0M5UxA+wNu5JJvKXBxLZwpNhnxQ
	+yHql3WlgujYb0jf90r6TQGpbts3/w0fFfdJCxatvyAVIiL/ZjndVE9wIG4Cs9vk3e4fuAzEY9H
	gCNAaQWm67TBXO0uM5Ah/ac/fodAvfKahLeDjmX4JB5nQxYNCaWMzvUoNSC9xLDKJJtT4cmDPRw
	==
X-Received: by 2002:a05:622a:50b:b0:535:a5fb:67f6 with SMTP id d75a77b69052e-5603fe3ced9mr8705061cf.66.1797383695053;
        Tue, 15 Dec 2026 17:14:55 -0800 (PST)
Received: from localhost ([199.170.132.196])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0ccc85sm7606811cf.24.2026.12.15.17.14.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:14:53 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH bpf-next v2 07/10] libbpf: Support overwritable ring
 buffers in the record API
From: Tamir Duberstein <tamird@kernel.org>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, kkd@meta.com, kernel-team@meta.com, 
 Xu Kuohai <xukuohai@huaweicloud.com>
In-Reply-To: <e67c9314275f1e9fb259d89794d81c802714d187.1797349889.git.memxor@gmail.com>
References: <cover.1797349889.git.memxor@gmail.com>
 <e67c9314275f1e9fb259d89794d81c802714d187.1797349889.git.memxor@gmail.com>
Date: Tue, 15 Dec 2026 20:14:36 -0500
Message-Id: <179738367697.23203.5676468636778535968.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1192; i=tamird@kernel.org;
 h=from:subject:message-id; bh=VOrWmae1TBI3eBeG/TqPCyYGgTyhIEMHLCtdt9sPjS0=;
 b=owGbwMvMwCV2wYdPVfy60HTG02pJDNmKz7ga4z95a3l2X7oi0xnKwffGpPq1rPlGTV5Oe6u9G
 9jze/I7JrIwiHExWIopsiSKHtqbnnp7j2zmu+Mwc1iZQIZIizQwAAELA19uYl6pkY6Rnqm2oZ6h
 kY6BjjEDF6cATPXfc4wMt5ZufFZwSbvk93v+1M1/PS9qC7s/Lrg91fKu9a1DTayf7jAybLzblef
 zuHtCZOqVKSvVBFk8ZPSeLX9s+OL39gezDukc5wYA
X-Developer-Key: i=tamird@kernel.org; a=openpgp;
 fpr=5A6714204D41EC844C50273C19D6FF6092365380

On Tue, 15 Dec 2026 16:52:15 +0100, Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> + * If records were overwritten, **ring__next()** continues from the oldest
> + * remaining record. *pos* and *len* of a returned record are already validated
> + * and don't need this check.

In overwrite mode ring__rewind() only rewinds as far as the oldest
surviving record, as demonstrated by subtest_overwrite_invalidated().
Can we qualify its documentation accordingly?

[...]

> +		/*
> +		 * A record never ends after prod_pos. If this one does, the producer
> +		 * lapped us by 4 GiB on 32-bit and this is not a record header.
> +		 */
> +		if (unlikely(rec_sz > prod_pos - pos)) {

I don't think we can promise that pos and len are validated if a
producer can lap the consumer by 4 GiB.

For example, 178956971 records with 16-byte zero-filled payloads
advance producer_pos by 4 GiB + 8. A consumer starting at 0 sees
producer_pos == 8 and interprets the tail of the last payload as a
zero-length record. Both the rec_sz check and ring__invalidated()
pass.

I'd prefer returning EOPNOTSUPP to silently returning garbage.

-- 
Tamir Duberstein <tamird@kernel.org>
