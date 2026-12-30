Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589846;
	b=xNQGWTI4qfA2f06yLD34Nl/uApfQ/GrPxTq8xzpTwHm5FJmZe5sfPs+6L6xRNZzhTOP4
	 HLNBeoTfqT/hTPg0aJyhijBKdqCka/L/wbccuka4zxytcy59zUcOOJEGgdL6DnhhLwv+W
	 kF/gET1G1Io98fmC+m1nAzVC6TBjl1ETxnbYwgs+9ufzUVwWkGLjAod0gWrcZ/i5FuhYY
	 3qZh0QMQZscpjxU/OsXOXW1D/dFzfSxZ1qvWeQK7PwRZeo8FO0xKKkqWymnB9qGQLkSRb
	 YMw8rfCznLyH3+0y5/TlslxBPZF64x3EysbdFqWqRDqe9BNouS0Q+Y8BbfNIFMtS10g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ywO9oPZIw0BKZIJh4PG9PnEHY7QEH69rP8Dar8LEkh8=;
	b=yTH5t31mDenLhNgpntSyciGUZs6puC79owLFqshafkQBBZLUroUtojkNn9BqqRI3ycXi
	 GLvz8WYRna5j7CfRfK8qXvGBpsTOJqRBIJhI8OWFsufDBVNqolKRXqeMGH0s3C39PlkT/
	 mjXK3FKkvpG1KG7RAPbGwmS6goMjh1hXaF+/ElBJJhNw9uWaT8qn3nEqLUZIVOqhGRvuh
	 J0LCxo4cvF11j5i0HI8H0aPvfpJHtVSTz+uCUDSnNAS46YymkuT76BaXTzt297FtCEkoA
	 Eh6HdqSXaetWShmPTaiiAcGS5Htbie25ov6yFJ3GyDTzD/YYiVwyD+NMRAplMwHm1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCgYAhcQ;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB2D606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 00:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB2D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCgYAhcQ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so8186808a12.3
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:17:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798589844; x=1799194644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ywO9oPZIw0BKZIJh4PG9PnEHY7QEH69rP8Dar8LEkh8=;
        b=JCgYAhcQd6iOnVnKsZt4msvCBDjHQ+uoO1Zb6EWOXMnBRDq7kROY/rCCfKHNuJD+/I
         cgYirXsJn0K5idYsMJq2x/Go8zwr04m9Z4ib7KlnBEwuw62QxBaCoAQQfdY7jm3TMFT0
         kt3gY7GxLyvnsiEykkQrnDsEvCQw5ToBrVpL9jXOuEnZpbWmBhmKOJDscgHGkTpj9dCq
         it/nv9WBD/9Od2kxDUdx7UU4ZFIqrwTuZ8GnVDNuTjKv/FlaEUChxyA76vpwdZvUz9EX
         5XCR0ypVOOhQjf7ou6FX8bELcTac/7Niq8M2fzziToM2VN/t5WPLYAjL1hrzn34IH5Ef
         JAYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798589844; x=1799194644;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ywO9oPZIw0BKZIJh4PG9PnEHY7QEH69rP8Dar8LEkh8=;
        b=YmaGj+Tc6SZmwxko01zKbhiiKUzUc08nBarZu6z6AlB8kM82ry7W/L0b8R4qlcYt49
         49xdEbnOTVgTQw3hWoSrzdexOoWGl9GFmN3BdY8kXwzBKopMJqi7VgIF04s1G4srW3mC
         Tkj14wfrg1fjT65PcA8JmTNkvJOpGBhXILqOYe3uXH6N4zHW2F/VpiTeDeAjPI7/0D8d
         M4+MjkB2HAgN8HkTgXdUOGyKnC5OZILuLV+4PC0I8jrR+9oVd7YnnW3RW7QdSRagyT30
         dDhr7J30Uzp5PMKT18ATJFtbDNXjNLuhoCoE8M3e0VZxmKRVwn2QrVQ0yaEOlY6HkAjv
         ZIHQ==
X-Gm-Message-State: AB4q+uFvzUSTvrK5UpMqxUT3ZdXT6wosfPpa0kLR2GNJQJvYd80e1N5P
	VSrm0AI3dH7NlOxCNwwMB8Y61+LJsoaRtNw4OnBPRNjMjxbS6ntkkcxC
X-Gm-Gg: AZFdTZdNjUq75qlp4prUWXiJnaTYnja1FHMdlNmzCj/Rz60SMbmvFhNo32Ghbnt57+B
	hhIVKriW22zYy5EXhbHNOYD6Ai93QxS33qYcjcKOV30Q+zBk3RI2AYXEMUnVhoTc4sDXZxMzLLc
	tDGyqW6rXLhpfqSi+uNLcln1a0ZoN5LapM+fLrDy7crZQIrOF3fw9CnjKRKobZoTzs8p+60MRJd
	3Ks2useYxtQYH2gUCZ65nHL0A2+ZhMjoCO4X000yBv3RKiZmVRvEGG2LXoGvUL9gtxFeW5OWjN5
	wAmLbcd3AwQbiWyRdiq1P3/wsDyioDG+qG2UM6sxT6APCkI+turTILjBI1sSqnGUM0KZPEqBdYq
	OJ90O1ELcQnL3YtLcPOpWfzEa5hU8a6MOsT+tmVsbp53c71w2p4xwuu82UXVizRqMD31t5RAT36
	yzqu4wsr6Ql1QkuZhbu6LLrvgtw5N3xmHkWMbkHZr+BlDeulwBYwFQ2yxEm6pM8YFH9gNkFbNsw
	deShvNcPubDfXZveEtG8ULifxEWWx03PGTGsOhFpMB9Dp+r/Pr5UlKJlJY2J2NYQEAFfAJl7YOv
	HCTW4v/Yoi8PiG97KiHi1g2nJhgLzG+Fe+s6QZEB20edNJxWbekSsHfdftwANwKQqO3OJvxuZ01
	onO3igqIGtFEvpnXgCTuaSbLqJERMT3rkDyY3g4FI4jJITJj2sbFLZEDTFRdCW8x8d/HyEj+nP+
	bgKV7zRceGaQTpbFD+Jf/NkNt/yng6tOS/HCxAgMH4
X-Received: by 2002:a05:6402:2714:b0:6d4:8ae9:623e with SMTP id 4fb4d7f45d1cf-6d48ae963f8mr10256602a12.6.1798589843843;
        Tue, 29 Dec 2026 16:17:23 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf94c8ecbesm8602893a12.30.2026.12.29.16.17.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:17:22 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH bpf] bpf: xfrm: Fix netns reference imbalance in bpf_xdp_get_xfrm_state()
Date: Wed, 30 Dec 2026 03:17:16 +0300
Message-Id: <20261230001716.1777119-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229233225.1738174-1-utkuerol71@gmail.com>
References: <20261229233225.1738174-1-utkuerol71@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Follow-up: I have now reproduced this on a live kernel. My original post
said I had only reasoned about the defect from the source and the conntrack
precedent; here is the runtime confirmation.

Setup
-----
bpf-next at 204d9a62039b, x86_64, CONFIG_KASAN_INLINE=3Dy,
CONFIG_BUG_ON_DATA_CORRUPTION=3Dy, CONFIG_XFRM=3Dy, CONFIG_DEBUG_INFO_BTF=
=3Dy,
run in a throwaway VM.

An XDP program calls bpf_xdp_get_xfrm_state() with the opts argument
pointing at the value of a BPF_F_MMAPABLE array map. User space mmaps that
value and, from a couple of threads, flips opts->netns_id between -1 and 0
while the program is driven in a loop with BPF_PROG_TEST_RUN. The loader
first does unshare(CLONE_NEWNET) so that dev_net(xdp->rxq->dev) is a fresh
namespace with a low reference count, which makes an unmatched put_net()
observable quickly.

The dangerous interleaving is the one described in the patch: the get gate
reads netns_id < 0 and skips get_net_ns_by_id(), then the put gate reads
netns_id >=3D 0 and runs put_net() on dev_net() without a matching get.

Result (unpatched), within a few tens of thousands of iterations:

refcount_t: underflow; use-after-free.=0D
kernel BUG at lib/refcount.c:37!=0D
Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI=0D
Call Trace:=0D
 bpf_xdp_get_xfrm_state+0x3a9/0x5c0=0D
 bpf_prog_f1a3ed9161e30e83_getx+0x70/0x89=0D
 bpf_dispatcher_nop_func+0xd/0x20=0D
 bpf_dispatcher_xdp_func+0x12/0x20=0D
 bpf_test_run+0x384/0xac0

The underflow is reached straight from the kfunc: bpf_test_run -> XDP prog
-> bpf_xdp_get_xfrm_state -> put_net -> refcount_warn_saturate.

Controls
--------
- Same program and kernel, but with the flipping thread disabled (netns_id
  held at -1): runs to completion, no splat.
- With this patch applied (the READ_ONCE snapshot) and the flipping thread
  active: 2,000,000 iterations, no splat, clean exit.

So the bug appears only with the concurrent modification of the map value,
and the snapshot in the patch closes it. I am happy to share the reproducer
(a small XDP object plus the loader) off-list or on request.

Thanks,
Utku
