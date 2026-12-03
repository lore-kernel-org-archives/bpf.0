Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301950;
	b=QaSj/DFtqx0pjptaJfzC9t8HrRcA61IJJQSKEnvO1HUhMn/YfbaFS5wXMk7pZEcmoEUH
	 bYVmc9yQxiXXB/diZMc/YaxKrl78JsoeGi2MQxOsiP7NQ5Wiel7mP9TCCYfy7PiMkU6Fq
	 4jRiSI7xyfRKELb6Vc+iEZXJ9ayorsuTaLL4QI0eivJ9ZhUpuNtIt8ZVid91VcITkxPBF
	 hO6N7NMD6EMFyzlopA/I8BSbV3gh3aNpm5YxLjVPT2Nt32l9fDQOGR7mmzlYyMNTXqJvs
	 RzRW+eMU7hJjmpr3xq/K+OXt6KHvc1nSRDwG6iHCN2hR2TVqg4r+5O76LUoYEiTB31g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
	b=hVHcwjv/mP2SlIK0WVE5FQ+1wjson84/2dVXklbjD0bf3bxmY6vvvXt4s9XB6sFS29/h
	 8lb/sjtafJEVmryI09avvB6sKewGrrqDy0RXd6TJeJQ8M5j8pXOl3oAIBEc0Z7kXAko5F
	 P8ZGXSivL2svpb2RJ0FeMoy07JmY9i9p1wTvVqJtZ+csodCMNg/kI+pUosgAS1vLcbSRz
	 fT0+gDOTXRMaf9vhp/4haDnHKZdHjdWmSMwd9hqm10HeleGWxONuvMKXkyWF3BIzKlTQK
	 dgd0gOiJHij4m39rJOmbYtHZvSQY8VR1zLz/7XgD1YQY5QnC+VEj0qsqoXxz/6Pnkow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lLSGcWcu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9DD606A32C
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 12:45:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9DD606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=lLSGcWcu
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b47eede22so8454785eaf.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 04:45:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301948; cv=none;
        d=google.com; s=arc-20260327;
        b=Ln2CmgUYp50uK2NxgfUOBaYOWLQD7a9quC/CcW9DUr1J9lUM8bpS+7LO3UVp1OzwjS
         3S+aUk15JyD5pBsedCQYMBpMcEjUXL1NvY/CnxwaxXsozSg8S3Qs7C9rsrVnRbMxijBs
         OUlEux9kTVnC/HruRb+RTQhMzpRZblkOK/VtWfxjEJoFZ4Yi4F9oqlo/P2J/GHh+Aur2
         2s3VyN6tWGK9MYezA6GS5rm54p6XRX1k6q2yPKWRwWC5BjbbKWZBAHJtveapHMKaWC0g
         xewQJLWrViwh90MeDszjpqHHxxMmyut3nMNNjD9QWC/ZWlk/RUCgJtCSnhhYS1JeU2DB
         rTtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        fh=+FjjibUX1htmGZvPng6++N290KcQuVyHUj7/Ix98ygU=;
        b=Hd2T/dFpwFiWr+51vJ7XsOI1qQeygGQlhoAZtpv5dRHHaME+EakHzGruz9vACiRayp
         cnvbNikS/6IUbVCuElqFProUksa98k2roznbJhtwii1pSgOwU0uiCVdrfkjpz0LjNI89
         oa6Hl2PRiHhh4eBzb0xDtpOTD3JI2aaIV2kHKB15eFBl03tYG2jgsQaMoEfjB9pC0TIi
         CGbhfOZ8+JKHhKRQd+A6R1/+n4rvHr5xy6UIha5nFLyfIzYkxydp+Nx+yD/FF3Wx+cMe
         2qfrYy0cWP8n+nsX57EQMa+w3SiAeyGEjTm30Ihi6kPW9e17cAOYtqPsuH/QCVrPsv2l
         C2MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796301948; x=1796906748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=lLSGcWcun3B587t6S1Xl/w5A0rQyxd2uTu4dklnO7rqA89QlyoQp76dV5LrLPa0HTK
         42CsAU8SZ9hoDZQadrnLxAhmDGRt1xCuALM9xda4VBBhd8j/3OuR83OPzYY3onyak69V
         HvlwGlhzbnak6JW9++eMDJDkXbT41DXa8Ikh7v6XPHd/EqISPZaM8mVZ4Z5tmbdfCY36
         MoTNCUW4H0IMwxsTCfGGoOs/RGasw7g24FrQXkc3zJpsPGZVaAhuVBWNA+UkyxYq1CoH
         NYhWcKpqqSA0YJVE79bpzYUGi6ou22L7RsDyUKAH8pUsCdsEGP9kzw6cg9MeAdoszQF5
         IQLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301948; x=1796906748;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qlq12qRe44hsaQhTm+CbcsbsyvM6VjeodYqqAwVVC48=;
        b=qjPMaq8dNg+bGvk3ThjAe7J19LtA8U5sD6W9E6SfXSnZITerQsrFH8l51nYgaDSD50
         9BTBIDED3vbvqVu+/EdQhv/lFAFBVJYd9/owndS2nuKpMrJpofVyb5S9/z/6wIYzKAX1
         ekvJyZKP3N2rYL3AlqD4i9Vss11hYtUuBbIBe7Jlfeo5i/TEfEV9XbZJszCsYMXeQb4a
         4P/Tuk21vTzdRPsrCtz43okoeCwp2A/9+8F6ZHgVz6hiQxbsVnuu7PAp20br4ZV9/b/r
         4yvm469QoA9lUd+2cSBvM3UysedN6NEHVpVUIG7iJ2d2t3e/BG4dJDm+lUQWZiwrdQM8
         92wQ==
X-Forwarded-Encrypted: i=1; AL+hErGHDePFEw1iObrgUbAtm9/0j0A51QzEEES1+a/i1QQ2dXqoNOvekYOLj7S1//RTCBGahYo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hqTXUd3k4lS4QgGdxPwJ6GXfnZq4t7bOMsWUyUKI1SRBUfbpu
	pwDtiHJDhyxzVTKVVOfZG17V9e9nfIuMKIs9BaRgzffMme8QTs0ef2F2lZvLSA2u2J+/+QXuGte
	G30iDMgOpKkV+pGfekQaROH87TVm4ZxzmEkZQ00wKfw==
X-Gm-Gg: AZFdTZcHE6X0N3/pd3glGRmwLX5KSKZCofNdMfvsv/4xw2HCJAyTBFmrjUafSX+sOWr
	fzk11F+nf2TXT368Hh6X+eSCivDJHj+B57ZvgOhJDUUDDPy35msWHNw4u6SgXCT+napz1+oaXVg
	CVmNMAsVqwpHoeNXPJqnN9ngGv9K51yb3aaVbHwnM+eyuUlZyS+lTmGXpr325MKX/fKi0vkaHii
	T/9mt3uIlv1ojVU86hHY+VN3xtTROgC33AJEvVd/GBkoKPuj7f4Ylv4owrxYNPWzNzPwOgyILij
	8hXlqA4L3ulXT6Pq7vlveldUKxvYqz9hU1883fOi7KQnZEmtRttsR5ypRKRmRdJEdGvNQIxFCiC
	UCJgjG6GjM91TbuEYbhN+8ma4DAbrLg2FJ8gf59LZsOlc
X-Received: by 2002:a05:6820:3284:b0:715:2787:e1e3 with SMTP id
 006d021491bc7-71b39404b4dmr33133352eaf.14.1796301948128; Thu, 03 Dec 2026
 04:45:48 -0800 (PST)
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
 <20261112104149.38589-6-cuiyunhui@bytedance.com> <20261112120928.24145d44@pumpkin>
In-Reply-To: <20261112120928.24145d44@pumpkin>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Thu, 3 Dec 2026 20:45:32 +0800
X-Gm-Features: Aa3M54plKhhYTVJv5jmYIaYHbKPbZrSy2_OlDe_1GLCODGHVOQ5_d20XSOtwK04
Message-ID: <CAEEQ3w=cKqHnV_dntSLMMBBhB-n88YwmybK-KMFx17JNbBhUrw@mail.gmail.com>
Subject: Re: [External] Re: [PATCH v10 5/9] riscv: implement preemptible
 this_cpu add_return operations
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

On Thu, Nov 12, 2026 at 8:09=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Thu, 12 Nov 2026 18:41:45 +0800
> Yunhui Cui <cuiyunhui@bytedance.com> wrote:
>
> > Apply the recoverable per-CPU address handling to add-return operations=
.
> >
> > Native-width AMOs return the old value, so derive the new value require=
d
> > by the percpu API from the operand. Use Zabha for subword operations wh=
en
> > available, or a masked LR/SC sequence that returns the updated field.
>
> I can't help feeling that some of this code is the same as that for
> normal atomic accesses.
> Can they me merged?

In next version, this_cpu_add() and this_cpu_add_return() share the same
implementation, and exchange reuses the common AMO helper where
available. The exchange LR/SC fallback and the compare-exchange
sequences stay separate.

Thanks,
Yunhui

>
> David
