Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796301456;
	b=1ILuLXXEelS8NxkDh8UJWY0Rc8g0GwNW7cmudC3x1JbIFmC+VnyQF59QuxbOXnOKRLPd
	 UtLZGbQdeeN6lxXDyna/VeJ1UW9pFcnnH7Kdfo7wRLD2yilb9sXAtvzGqES+S9wz7YsRF
	 vMTYhiCSdr3rkiJKiTIfwad3ug+XzySEwMvjdGJxh94BK98PwZqekPpvQzuEH98g3q4rX
	 ICRJoO/WsO+m2XCUxD4/+COsMC2MK2kqLxdi1NsobzQaLGDI0u8RiZiCvlkYzEtJVIAZp
	 YGlFHU+cIP/kganzprl03i0n0/DE2JYpHgkhkebz4F7IITAjLkbXWG+K5Xx+/s8LX0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
	b=JPLUTHHAgOyMQsO2Y+YgDHTN2ifeaX4XO6ohC4U/auhfgUNgHoFbox0K1sq6lZ4fdrYc
	 LWv+huBVE4jnOPuSIx2419Aya66nfj7Clmehr2hHgpM2qHPYG8SWJHbeyYCKBkwl3HYTh
	 hR3mnRAB26bUZ+kGWhXfL1UdohoCjNnyGGUJAT5W3rOS3s2vbdJlT3AO0Zov4zVLtvUfM
	 OYvuGWi08QUCqxQVD73uKq82w/4ieR7W1QoneWC+aQNytCyXCatKZsjW1crNmy17Oh5to
	 utSN3rQ58KeMDhQzbLbYZnyoVAgkKxBtfpN+utJMA+9R05Cvtba8peiG/gTV7Cm+uow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Erudtu1E;
	arc=fail smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1751D606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 12:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1751D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Erudtu1E
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4b28d7c729fso10796539b6e.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 04:37:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301455; cv=none;
        d=google.com; s=arc-20260327;
        b=Kr6pP94Ox1nBsF95V9DSNXkNZbe5FrJ7m6VlZWit7ZPEVrOQ6Q+XX1DsSELzxFlSeb
         6tv7ZlZFc4q99uPOXF74i8HrhstWyHISOgrzc/ckhsIBD1/b9WCnSq5MYM7T/Ga785aX
         RqoTGDH1cBeVrFO2YjU08xbbHa+YlpKvkCdnSeitDtoW4Y4K4YKSNy/h5H3/WXJUWfQe
         BXB0gQO5n9FpcjmIpg03Xy28ap6RQv/VdtcjoGRn779+s0Ijf7wTH6riptzlID3CPa5r
         uSV/ZZjytaia9X+E2g53R5cCjpAmoYFKA9KAy8VltU5FfQlpL/2itSx/GeiDtyUOeiOv
         gesg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        fh=DKiAGmiJ/DDaHwlEoIHz126iDwBXlsmJFV32cJJXrdQ=;
        b=SO2v0Ia8IkEp/DQuRLAzqfDHz3aR2sR0JULtj/QPpEOxEpjMVxDvwmnwrypqhDHKjY
         4XXGol2PflhAqGhcMK/au6/uUCel0CAqCzAvhymfnan2cm2P4h+APCTlN/fhtFzuen8e
         OZ2j6llw3ljph+UClq+YrTBWOrXkXjhumkKChrWKODd6wWFH+0NcJQYn7MT24WLTSsFl
         RTM058nE08X/Mzzhdmz9K0MK6PyRPVHtNcjWEfmSoV9YvHiEc432SpbkQTYp09hss7cv
         xUjzpatopKPiBxwdNFoVQOIERHKD/KD7XkL6ZvyW3wQ/StCZ9PiONU8pgsAj48rljnhL
         U6kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301455; x=1796906255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=Erudtu1EMx6ehAaAi3Mst2vww2YSBfl9DOiG8E0a6YQMMXsQ/kiq25MhzJqijvzc6/
         iiYe8gkVf1enN7N5yazdRuEZAsM+9xsACb3Cs8qcnLohEF4qdIXwBEDaD0A2xhGsfxnD
         Xjym2PrH+/cSpt+DPnOVhdxEX+ziQt50FUKAcwp/sCZgv5N2K98hTNMyu8m1LiHWs91L
         12nRyiZHbI9993+YeAuqiJef5kwJUsIlJ3jWcyQ/ivHEA49pmyZcnODQqnpdzhVVJlQU
         b8SMWyxBfGRnWNSesILlyIBaj4GbGAEBa56AVWII5GbIIuigVjfbH+kjfsVdBMQ6XJm4
         e2Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301455; x=1796906255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E4IoF+kXJiOwNtMOzXK/1CxoJ+JRYqRAF7v1RoNTQ5s=;
        b=BvZaMtiAmSN6fNWXjqotNBt5ZRS3lW8SyUMPO7DeMv4kfOTv8NXPjF6USbh9vy/AQf
         i1611ekH2hDlTqC7hYgdDGA4xTVfFDq6B7hsHHDK7ZbZEZZizvZQ0Nu0bWG5EsoEEqNK
         S1mz6vAISstDc+EIllNtuedjeV9v6mhnV3rJ2C5D/4kZLaxFhE6Fq3WMKibvG0DLZPE1
         cP5aYKT42bUsH2k/UHSqtd6aXRULXO7MtIcY+YPduaoJoabbHQHrwqPerxaqnXMBsDYY
         IVLidjai4sbZvQ2BcsLMfLxyKNkjg9roxf5QxIZTnNkw4KHzXOab641ua2hTUy9gfcx7
         mpOw==
X-Forwarded-Encrypted: i=1; AL+hErGJVNh2l3w+/aefGUBfpv99rOlEsBG4J6U3EKMmbujIa0hZgYT+DIzlmg++c5eorHLBYlI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+FdYrxq3QMhmodkrmJ+h30v63aW5Z55j2i8i9o1ZDBWs/nThZa
	0l9Hj6ZexT2rgLbBKM8hx4A9iaRs/2XfiofglU2ZRf+eMl4IxzdPdc/5tdSDNANH0Dh3vzkwSR6
	ddme2RrdrPFqTt7ioNzuULSMMhf0VqNR2Lp7SxTn+vw==
X-Gm-Gg: AZFdTZe0YMVQWq4u5642S8MTJ6iwGa1+XLadZKQQyutD2OGRsDu1iDgK2J/vf1Qf7zH
	Qa97TaNYJTwHEAqOaCGeB8+6iqDwsXhxMk2O/EEddMEhnGc12Vyou1lad88PgEXv6z1D6fJcISB
	ps6WotXx0eMkrmwDc1AP5NQ/j9Iu0aXhrflksOrVGIJvfYdoAi4lfmKn96XOjR5QOOc9JvMzpJ5
	mumv8ZHjgIuDSzk99iK+h4/ERzfLCdjZPrbYTDK+9e8X1irwIULrssL5RBDejy8b89uqL631Bbs
	ZhXtubfM5tQ+f2z3s+QuMS2l110XbmLOU+BVet53WF1lDtCSvAtf8v5i0e0F4CIEuQFmo7JwC7a
	TLjfAXbXxyIILGh45Ewn9ieFRuLqdVpV/CidlnXw6QLvY
X-Received: by 2002:a05:6820:a510:10b0:6f7:b0e0:63c3 with SMTP id
 006d021491bc7-71b3963c8fcmr25482186eaf.86.1796301454887; Thu, 03 Dec 2026
 04:37:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112104149.38589-1-cuiyunhui@bytedance.com>
 <20261112104149.38589-3-cuiyunhui@bytedance.com> <20261112120248.5c8265e2@pumpkin>
In-Reply-To: <20261112120248.5c8265e2@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:37:19 +0800
X-Gm-Features: Aa3M54qbBZk71V83Jj3YVDOw8hblWK5Kf0VurdnZnLULpdPhuRXCkt7qI3V89hI
Message-ID: <CAEEQ3wkJijB8uV-i92ek6vaZZ4TTfpbUYJbSqx-=m-NPaNTeHg@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 2/9] riscv: add infrastructure for
 preemptible this_cpu operations
To: David Laight <david.laight.linux@gmail.com>
Cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	dennis@kernel.org, tj@kernel.org, cl@gentwo.org, oleg@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, martin.lau@linux.dev, song@kernel.org, 
	yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, bjorn@kernel.org, pulehui@huawei.com, 
	puranjay@kernel.org, broonie@kernel.org, dave@stgolabs.net, 
	jszhang@kernel.org, tglx@kernel.org, conor.dooley@microchip.com, 
	thuth@redhat.com, ajones@ventanamicro.com, ben.dooks@codethink.co.uk, 
	rkrcmar@ventanamicro.com, samuel.holland@sifive.com, zong.li@sifive.com, 
	debug@rivosinc.com, seanwascoding@gmail.com, andybnac@gmail.com, 
	menglong8.dong@gmail.com, cyrilbur@tenstorrent.com, wangruikang@iscas.ac.cn, 
	atishp@rivosinc.com, apatel@ventanamicro.com, arnd@arndb.de, 
	nathan@kernel.org, nick.desaulniers+lkml@gmail.com, morbo@google.com, 
	justinstitt@google.com, qingfang.deng@siflower.com.cn, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, bpf@vger.kernel.org, linux-arch@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Thu, Nov 12, 2026 at 8:03=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:42 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > +/*
> > + * Mark a region where the per-CPU offset and address registers may ne=
ed to
> > + * be rewritten by exception return after migration.  The three regist=
ers
> > + * must remain distinct for the whole region.
> > + */
> > +#define __PCPU_GPRS_BEGIN                                            \
> > +     __DEFINE_ASM_GPR_NUMS                                           \
> > +     __PCPU_GPRS_ASSERT_DISTINCT                                     \
> > +     "li %[off], " __PCPU_GPRS_VALUE "\n"                            \
> > +     "sh %[off], %[gprs]\n"                                          \
> > +     REG_L " %[off], %[pcpu_offset]\n"                               \
> > +     "add %[addr], %[pcp], %[off]\n"
> > +
> > +#define __PCPU_GPRS_END                                               =
       \
> > +     "sh zero, %[gprs]\n"
>
> Those are quite nasty with all the hidden variable names.
> It wouldn't do any harm to pass the names though.

Thanks for the suggestion, David. I'll update this in the next revision.

Thanks,
Yunhui

>
> David
