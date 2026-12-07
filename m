Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685601;
	b=dO1Yn4PwmKebplghCc9x2pTHhIL6O6TQ035COSqGnHGR7KSf4tTSrMyR5RB+36LjtBz6
	 6cBzGz6pnS0IJ/6zmKS7Fjw85Qf/e+rJBm+hpoSPwcQ5LOzSyvKx2VLHF8ZVZrtr3b9hM
	 UErUpU7iO0e7McRGPMtrWsiaBoIKKFd3y8o9h80sQF0YDkk88ANoNorMLgX+99rpvgcJu
	 MKHGWGE3/sdsAes4lKfTScRA2XffwZ20TNc96wnNzztN/jHctv3ayE7MDaMMso7c6nrRz
	 BRdDLaVG62QBTczcMigcImOc88REcvbqO83vTG58/86GtidrcrxGKiusINowZ60T8bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=eEiz5nORZzqpsPwr94dX179Uyj1dxa8b5QJC7dduWhc=;
	b=3V/pOzZJ9+XSYVzjgVu1DrVHEnU3BQn4JOYyNYWZ6v5j7I2sS1d3k5r+C/6m8Da0J8eE
	 id2/0HuZbCHl4Uf1EiMmu3jS+PQH4fB25FZ9JIHAT/R5sZRZqB9yh06dU7IVdr01VNvPc
	 uIfqKCaMqRH0krC62l1quz3WhCVxsTzHdlcGb7oB/VyCBzs1k0JOzNP97ZnvGOAgl8BtJ
	 djW1szvY5284sWF+fqUEvwTqoFshPqJHwRlmSmUIqQPk6/5Q+kxYfH1dezxgsSoUDlZxG
	 JPPL1CvlM5xvvf+HvinKVUVTTM5RJT2ydgfEnSjqEkn7w1VjzSHlVQS3KjNMGfFe4QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEyvAE4s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9998D606A31D
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 23:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9998D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEyvAE4s
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso1766708f8f.1
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 15:20:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685599; cv=none;
        d=google.com; s=arc-20260327;
        b=GqEPwz6gnQAm75ydOCYYwtmDtvtINmN08HmdrtkqQpnn4EEmhCB67jwiVdTJb0fJaH
         c0ma834nRdp8FZT/QiZSClW7nvMd8Ux/7/Db6T+lZLpg09RhyQi6ii5jY6iMcK0mE/tW
         GWrYCVGaGMEQWpJcIQRKM/szT1FCZFVPPB95DWQeKKQQfDZsFZ7LZy45QDg0t0HNPOG1
         FMcmwAwfljqgBGiUcYEPj4WPv5d36k3vxkMDDe48EKOiB53IN3DABJHgcNBp4lPt930G
         VVROgKgrAArUxN5VJWh/2L68UAxcE0TLdDXaBaXqxGomoNyZRVuFTLtDNfu8gYWYl19z
         wagw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eEiz5nORZzqpsPwr94dX179Uyj1dxa8b5QJC7dduWhc=;
        fh=3yO4f53Win+9QJd9oR+ZsGBTMY8gb03xCpkImDIZIpI=;
        b=OLQ78Bd3Vk8dLaNC7lHP6P7y4+UbFFa9oZEcI/ZtC4lmtx5y4v11OgylPzZo412RWs
         KzEReCNYH/nLfNRw+Lq6ohNP3hVrMDk1Og09hezpmQjZGg5Ef4bMrWJ+nv9qKYfJPR41
         60YgOt0fxHPwjj4q0dF+4sj4STOhKJj67nJNhfCBpDZgY1BseHnkq/z0nIB7dtz1D81I
         uoV9+q0NEQkozbgdCc+7gMOHCCQ1PAd6eH556Z7zvCK1LZ9WPV3qg19vIivuC5L9aeni
         xGjCRWCaan46w9UfCj6dwsYs5XtCFrA4lD9K3WG+lmSmTljp8ExdDv5FOX4W1Ea3TARf
         YSaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685599; x=1797290399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eEiz5nORZzqpsPwr94dX179Uyj1dxa8b5QJC7dduWhc=;
        b=KEyvAE4sNXiC8EHdPhfGK9WNz0RvYINY2lBwneoUaH+rw64cW7hoaXfQ/LnmtZ/Es5
         DOgBr4JrF0SCDfUw+qUSc7xehxy3flcUIAtf2avqk+7cvxK1yTh5uXHmMEvcADwi5rbt
         bf1hmgDO2QtVHRQeODNbGkYb5pH7Gme800DaKX1MD/d608bSmq2Ofp2PN+za2f0ABZ8+
         p9bf2D4OKz1JZvk/Z7tLXi63f1FMNhdQf6A6vjBb6FQLgelqTA6na2/rwAhx+cycV0AJ
         vtPZPioVCJMxAbQcSR9UqY6CdUqN643qfCO0BTE0w6h2sQbGq2AuY7wm4yA4FMldscC5
         V0bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685599; x=1797290399;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEiz5nORZzqpsPwr94dX179Uyj1dxa8b5QJC7dduWhc=;
        b=Zrb/OImz3TBfkUywkg25xTqokhESp3/lT3GnMhGcYlY9pv5O8MQbPhTHDN4MayqMCo
         QoqN1yr94suk/QxYPcTeAAPgmr3qFXL0wj2UQKuO00TAMjuFPAhmLAaFj/W5WRE2UfHq
         qqY1/jblyBhvrPzDU8D4Moq100zkkUcrcUhnHRs3QKgP9nBoIDPcjNTNxlgmgAn3lTF9
         C9wHuUoa9xhIMIrtRSpu2prNN6PXUIBxF0vPO6mR0QsJDKjn9cLUiVRc9euYDisrFNkM
         Te8G/vgUdlArf+DUsZnmqXrNVKXlnKOyszaCDGTNw6QdMB/rrN4kzkNeTQQV3JlEqsne
         9ArQ==
X-Gm-Message-State: AB4q+uHRa6r+Ils6+ZkqKhdIsFVuMnD/pSWVx2SAcwZvPhXTtQHv0j9Y
	528syS/rZurP4G9OjiGChYvLWWFpJ4a4/rFYnxkuEDAARXRa5PwFiQMBReZ5JsdrU/rwwcEhOth
	k/JgavHUiyN2huPkpSf0sdqN+3337F1g=
X-Gm-Gg: AZFdTZe6sbbLw/sYVx+P4v3FZS1kcshjUo65K2BLl2zq1qRo3Q0OoTViSF+eNMiNDse
	7fbxZqi8Tffq0r71mzKBVVrc9GpcALRP/mqNjWECNkIucRTgV60PWoAdU00aKy4Mry+oOKjtYqg
	UjRdFssFEJUkn4+rsafOIH3nMdJe87Ty73a1QFTje73K/Pr4J5I53CHaLQXVvg+iTS2lmDQm75y
	hbM9F8hcfuGuWVv3gr/Qk8CIwtyrxd8G3AdMidYAjq6ja3yIjydXHriVWYsaasV02AoS5eOrl2m
	wM6WUiJXhog/XQEyp1cC32SYETryVu+xo69X2Srs3XS9oQ9gxJv749xu7RD1IOiFttuOcgK3l9i
	OFcMTwtSZE031RzR0fr5yfwZdNv5rkk6wTti1fpb7Vytncy8z7sxjf/ZnVG/7k+pS5BpNS3pFoH
	ZIAEd40WYG9Irg9glZ7TpyJUXh3V+TAKOgEA==
X-Received: by 2002:a05:6000:4617:b0:48d:f4ea:49c9 with SMTP id
 ffacd0b85a97d-4d1ed1b531emr24854732f8f.54.1796685598711; Mon, 07 Dec 2026
 15:19:58 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207162225.83915-1-a.s.protopopov@gmail.com> <20261207162225.83915-2-a.s.protopopov@gmail.com>
In-Reply-To: <20261207162225.83915-2-a.s.protopopov@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Mon, 7 Dec 2026 15:19:47 -0800
X-Gm-Features: Aa3M54qpxb8kq_TVW2TRr1tL3D3FSpjC5wkEyV4Gp6zoWy4N3zMIwMOuuy_7X4Q
Message-ID: <CAEf4BzYbRSDBWTWbyYA5z47fJHpq-gGbSnvd8v6igi1Tn3ruCQ@mail.gmail.com>
Subject: Re: [PATCH v3 bpf-next 1/5] bpf: Use the prototype of a module
 function for a vmlinux ID
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: bpf@vger.kernel.org, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Viktor Malik <vmalik@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 8:10=E2=80=AFAM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:
>
> A program can be loaded with the BTF of a module and the ID of a
> vmlinux function. It then attaches to the function of the same name
> in the module, but with the prototype of the vmlinux one. When the
> two prototypes differ the program reads the arguments as wrong
> types. And if the module function takes more arguments the
> trampoline doesn't save them, so the BPF programs can clobber them.
> libbpf passes such an ID for "mod:func" when vmlinux has a function
> of that name.

I'm sorry if I'm being slow, but I'm trying to understand why we do
this workaround in the kernel if it should be userspace specifying
correct target type? I get the situations with dedup reusing FUNC type
from vmlinux BTF, if their protos really match. In that case we should
get module BTF FD + vmlinux type ID, it's still correct, right?

And if user erroneously specified module BTF FD + vmlinux BTF ID
*while* module's FUNC is unique and actually is in module BTF itself,
isn't that an error? Why are we trying to fix it up for user?

I must be missing something, sorry, but please elaborate.

>
> Take the FUNC of the module instead when the module has one of that
> name. Otherwise the dedup of BTF merged the module function into the
> vmlinux FUNC of the same prototype and the vmlinux ID is right.
> Loaders which pass the vmlinux ID keep working and get the prototype
> of the module function.
>
> Fixes: 31bf1dbccfb0 ("bpf: Fix attaching fentry/fexit/fmod_ret/lsm to mod=
ules")
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
> ---
>  include/linux/btf.h  |  1 +
>  kernel/bpf/btf.c     | 46 ++++++++++++++++++++++++++++++++++++--------
>  kernel/bpf/syscall.c |  1 +
>  3 files changed, 40 insertions(+), 8 deletions(-)

[...]
