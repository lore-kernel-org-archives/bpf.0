Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037673;
	b=c+YHDrVDR0vd4x+RDWt53MPFen7W9uqMpbATarmAt5t0ZVUl91sHFGy2zEO1yM8wURdN
	 h/sXvtoHiuTgJCAyBWaAtXH8DbdbTxs6QTLmOaU5camVGFwsHJdTIFrUqIeBwgVgpqOCy
	 rU6g2i2nqrNKQqqPX5oBW9sieFwlnFfqDj/ecicsmitKOx28ILpQhlPkxoVXGc/16AD0+
	 I0c65SyaeAr06LAHkOMIP7E+bjyJ6Mzcc9yIqHJ7W/ydsagT7PalvYGDJH849z22SjSKO
	 4IICs8HzLFjorn5v6RWLynM9V0vX0cUCa57i1C6ctKSdtqw5aZuGqHIcn5Qn7w7jPVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=cs+JCsK4u+eM2/Fp+H31R/Xsv8Lo9hG0CkJg5uVoV6c=;
	b=DHGKcLKG1w44PW8j8dN2myBe7ndeZukjnkphA2uSNMkSK2n/C1CEn5Jh9dX1rW0Dj8FU
	 bC9fQceXL9ge842Rm4iQhojVgmWcAQgdyCFmfYIk+SEKQpbGR83PsWLq5ykK82G+/NSRU
	 ivE4yLPBcaToKDB4kVMPpSizy2tUUy7hMN8JPEP+qFQY6DS//9WL1K+q66XRhdX4ZL18q
	 4bQ2cZOX0tV8scDxRCpIn8RZ2s4Ag6P/EXxOKEBAumv0lCuyhXGlMZVhOYPEISFuMrkbS
	 YY++FNzlr1dDAon6RSJaKl6DfitBzejFihyLHxeYDPjP11MJLq9AMJCpizbNLjIAK+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIVwwHuw;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0559606A31A
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 01:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0559606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rIVwwHuw
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-9a0f2916d29so431675241.1
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 17:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797037672; x=1797642472; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cs+JCsK4u+eM2/Fp+H31R/Xsv8Lo9hG0CkJg5uVoV6c=;
        b=rIVwwHuwQ0xJqBziOy/GJn7yyH9X03q5jnt6e6Rep2oVGTcYEncnZXPGw7UjGVoI6L
         hcx8OTm4CIMU2PvgfWy0soWS+2EhVTALvLyBbK99mrwY+W22co45vt05IapTCVZ7HLKx
         IogeycG6GcUX7DaIFFbVkC7MmXXZqrwA0c/1CB7Efx4SkaXJ/Ho3TgoC4i2JHNtG75uf
         UIGcz3SPqzvwE/UsTEMqkGWhlww61iyiPIkVeriHELiSiHn2Jpq1CZbKQYkppnoxH1c/
         qv8BM+z5flz2ZbI+OFLsHUckSlYg/srIAkU0ggx+HiYOqWyCcEm3flImC0EVrJl6gwq/
         ANwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037672; x=1797642472;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cs+JCsK4u+eM2/Fp+H31R/Xsv8Lo9hG0CkJg5uVoV6c=;
        b=TPxKCozNCStAc8+HFmriI2XJGgQozYiFagO5D2zSUf0sZ5JB/unzsWuyqxOgGWADJR
         48NycuDfDfMXOovBa1/G8NhbPd9OMFa0n0ffqUQWxJJJLCHnfxjC8RccHXLsiXDdcaCJ
         50Wpqp2XuLstki/slf6eaMZsfDSsbDopAaCXEOjd53M32IIMgKzFTZpgOyNGoH3rw3KT
         fNsNhGZeHnn7l4Vq93mEI91gOL+FqEoqlzNe2Qi/pt5MoY7RIokUpYc4uDbkHfq4U81S
         yMcg9om+da6z71x7Kf8CQGehUIGIq19KfGjL5gtLrux7eeUwaPlTxDdl4wgucerGV933
         1mKA==
X-Forwarded-Encrypted: i=1; AL+hErEO6W/xw9QkPE1l0o4/w0vxSgSyPWbaPGBT5m4YiFGLwuhGRfmPi57sr5I8wNydzp92PvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmgp1TnOUvY8u042rFNXZCKIJANZfjSMMimt+HPic0WrpgjCYT
	tm836OgyFMM45LVi1NnAfpva4fRFle3YlgzFhriJQ6hYSwEIJzE8UOl2
X-Gm-Gg: AZFdTZcCbf+7B4a9H1mQhEhYxqeXNNmlv5443vzcJPOAIebkvft2ViTRlKjzfbJkOrw
	ME+V5OCCdEHTnBk3fOPXF1tJcgA3b+c/wm8MdXDzqKMwLC1tcP7LDhWBci4TW9aTlGoUPRcjHf5
	FJKEWp36VFUNW3Y6ICGX5N5XH1gRwxfCvQ8VUiTS/VQuqfWxv5Lr2gTr3Iv5B53W121n2+Ui2EM
	VjjWi1YjDbRjJoGZvI9DkfhyyKRsQtiugRL+Fqy7L3NKArv//VfQxRMfBffyAMXB8mq8W1QyMvM
	ITYVTdQvkJ/HW65nhH2DL23fcsKUn97yiIXDk5ddUBoxMKMxrEz1jZoN+olV98K8fOs9AAn56Yp
	Gb/+EDrM/KfBbv8NEWQVf1elbBhb3/h4MkQvHYdXIdaFGZw1FPjm/ZZPUqPIt57VJ25d8tIbVnH
	o+eqs5onmKG2YOWGtAIk8hkjISkCHvgC18GhRmuNUIKgN9pl8Iv6rAdsM1PWqqm19vbCGDsimpe
	4CsUyKX1pKF1/5WuJm2DVkoqSLpWmsrCzSCgibiZvfzUMfxudEH3KCbxlTvdDbtQzz5mKhFeW73
	37Lxpz84/tjxD+D3skr5asLUMixSOtwviHBnnJpEf5eB0oZM1s0ThB289j8Kd/e4pDUPKmDG//h
	vLUg+F2Vn7K/SmoO93cxdcqHGCFeu/VN6cw==
X-Received: by 2002:a05:6102:e12:b0:7c3:8150:83e7 with SMTP id ada2fe7eead31-7db731004demr3494898137.9.1797037671701;
        Fri, 11 Dec 2026 17:07:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72e46727sm1556906137.7.2026.12.11.17.07.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:07:51 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 17:07:48 -0800
Message-Id: <DNICOS0WVM58.2E0XE400Y9U6K@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, <bpf@vger.kernel.org>
Cc: "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <kkd@meta.com>, <kernel-team@meta.com>
Subject: Re: [PATCH bpf-next v3 00/12] Follow ups for cancellations
In-Reply-To: <cover.1797033492.git.memxor@gmail.com>
References: <cover.1797033492.git.memxor@gmail.com>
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

On Fri, Dec 11, 2026 at 04:09 PM Kumar Kartikeya Dwivedi <memxor@gmail.com> wrote:
> A bunch of miscellaneous fixups and improvements.

veristat shows no verdict changes. The same selftest regresses as in v2.
144 builds of bpfjailer and krie progs change too. The biggest changes:

  prog                              insns                   states
  --------------------------------  ----------------------  -------------
  res_spin_lock_test_held_lock_max  30645 -> 47719 (+56%)   8817 -> 13355
  bpfj_fs_inode_mknod, 3 similar    25648 -> 25189 (-1.8%)  8586 ->  8494
  bpfj_bpf_map_check                 6638 ->  6545 (-1.4%)  2257 ->  2260

The other progs change by 29 insns or less.

Will apply when CI finishes.
