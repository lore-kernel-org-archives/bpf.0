Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564921;
	b=FkOyw7+zQm0bsGvh1B6meL1C6mUAQeBcQgXRaCzccgvxV5QJ5GJEz64trpuJUd9bHcrI
	 OwSvCjL6mk22+fgQn42THRFRLjFxuwj0XzXnzJjc/8buSb/L0G3EeJkqvveiQWOQ5I0x/
	 q13LARi478mnhz5D2aH+UvdhEBqEnOdBBe1P3VkOcNoPKhhHpOvPARednZ5L8TKXFfTOq
	 UQN//FVRHZE5WRPJPbPJUNB+OUnftbx392JxpdHdwsFs1N+kxSNtoYBZ+P5PBtY+v6yAx
	 Y3uy117KyIIUcr9TBehaTwDDG3rSpo5UhMMVG5ECozD8E29d8h6Lbwmpc6Tb1HLRAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=Hnn9qms8pl7G+6k0mFOTyAG36KaT8Kv4EM2ct4Ap11Q=;
	b=zfF9Mhvjfv4Gb7y1aGS8e/1ps6ETrJSASbu86ssZACp2ZOg7QbV2oFkx47iH7BYKepm+
	 tKzHD6N/5sfXx9UWRjx0w7IBfmlBsK71WZRJzWAXrFYDbDpKrwaUDi1s1D7cj7sSsvVMj
	 Mh9+WHQk1cW8RDTlDQz22bv7XjqS5phKopzWhHcM26JGX5Pk7QUaj90InCQyX+nsH5h5h
	 aMtgY1FGe38qeLoPVccMcxKl/NQlPG3t3sAdF0iRfKyRlOiaEaUDramPUQY4crld9CccK
	 4XL+d9Mdo/TtZ40Kg4iB+T7s5jPyXF/KD8KRH5NSVLJdcV4VlYtFBVIqGp+ZGWtqttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NecN69ak;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFE4606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 17:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BFE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=NecN69ak
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so46912465e9.2
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 09:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798564919; x=1799169719; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Hnn9qms8pl7G+6k0mFOTyAG36KaT8Kv4EM2ct4Ap11Q=;
        b=NecN69ak6xyDfmhN0npazXUfAX1D15uL+qC4Q7d4cya44O5yqJuGdEfRiyooZGR1ho
         JTKjGNcH+GDdQD2zcanUpzgd9cX65WeiHuNCcFDUGEYm78n05xl900ter4AQ/4qvRkvp
         sZ7WIKYXmabd2cItgbWivNSEzX1JmCUv1MFKQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798564919; x=1799169719;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hnn9qms8pl7G+6k0mFOTyAG36KaT8Kv4EM2ct4Ap11Q=;
        b=Ib3k7YcFwQsUkRrXmze9wj9G5v1F2lU/aeUk/jen2uWLzQeVb43iBYBRvfBAEvMGNp
         SS9WPneIS/gZIkR6PdUtbAc+d4b8L9NkoKel26fZTBsnTdrKW43cQK2Mp1yZVS2CKjie
         LBpnL2dwl1DnyGuN/KiyJG2BiisoXQZcwIXOUbKBoNJHjkRFEYcW6wNPe51fL7zKGBzB
         Mp3rz6ZCgH9wjANDTgmmHIeP9i0tNNRBQmR3xs1bN2kwL4GPCr11fs61s5jg4BxuLZ7e
         U2H2ycnKYWHgPXjNMCwIeLaJqyP6EimxlM/ITguwn0WF8/vrq6KDIseMvZdzpUDf/3Q7
         VLQA==
X-Forwarded-Encrypted: i=1; AL+hErF7Fm+pMmg0NutBSXujEcNzKc95mXFuWRAGLiYgNhaaJSnprH2oixerA52/n6c5nMz2+Ww=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7QD1zVu4HSIkKfaaCuKbl6w1TGFzrULzQ1DNRAdt8CfD89ar5
	Xzi54ZD4pjyDkCUtF60fT9onIpUD1qQ9NHX/Ymp8G2C4ilp+ItOFSiC9yifRRWXJWKo=
X-Gm-Gg: AZFdTZex5SKzr8FcGUSTAY0+MH5CVhQIsT+97pkwVH4o8cfrl1UwkY2NcPOvu9uI6B+
	dlYEUHb1NZNY5oWA0tGZXhSMDWbZ2gZUxkpxWQjWY8sQxhOfoXoyMsv5jWGj/ejbVvkitYYPrjt
	PuDnsn2pd495invfNr0B8LdEkIbjp/kJejqLzP2jKnub7IZXNusF/Vlz1P7vc7U4RtkCScTUC88
	MG22x68vPwl8Vvil7ZE04GDaWLtA4lPmntDfV7HIrpkD91YEaAK0kkAC/T0/ZXKscLqbRjDQist
	/of+99/PdL54mu7pGAFGOvs+rTbUo7en1AQgx8UvPuePq+Od4xwtZ3m3wtkpwzhDgdojkXoS+3z
	vM9h5HjVuDeoQLzNOd7ps2Rl0DZ/o4nlhbi7qIlTMQY5KXIAv1crPqzG+RiqreLHiCKLsH+O4HU
	fLhHKWV0kZxuqksA/Lf/O1LM5xwLzeoOnT1fr2zot5eyNHlCI5I9Ol23y1C44cuZ0YPKcIheA3m
	66SPV4GG4F7yjTn/ltpjKUWNe3bhs7K8UAbT9RvlqY4SjJa4hUDxA4SnU9vQGQFJ9qIH9MK0s1k
	eIQQYqlD6QfDOCm3dheIM3idJul5MUESC+SDtJOpzt061qFT/jlbHy/rpAHbZDfaWRbcD2ZT5YX
	d9KUy0wQnP+rpadYDLjaVbUSGXsZTjXYmXL2wjqYC135LFKyqurNQcn3KC37gd4LyyHg01bajWq
	umNO1c3x9gu5yhTEgZ/wjcf2GgdDLJAE1evRPulzwj69MEbd2b5jv4KY6yHnyqhBBVMp4/sziSj
	gmMu+OzS/b7sVubj/TGk30MEtM2gQ==
X-Received: by 2002:a05:600c:a0b:b0:4bd:cdfe:375f with SMTP id 5b1f17b1804b1-4bdcf8b1b59mr370857835e9.21.1798564918914;
        Tue, 29 Dec 2026 09:21:58 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a02::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm726756285e9.8.2026.12.29.09.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:21:58 -0800 (PST)
Date: Tue, 29 Dec 2026 17:21:50 +0000
From: Chris Down <chris@chrisdown.name>
To: Jiri Olsa <olsajiri@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>, bpf@vger.kernel.org,
	linux-mm@kvack.org, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Federico Di Pierro <nierro92@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"kees@kernel.org" <kees@kernel.org>, Jann Horn <jannh@google.com>,
	adrian.ratiu@collabora.com, Hugh Dickins <hughd@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>
Subject: Re: [PATCHv3 bpf-next 2/8] bpf: Add user memory kfuncs
Message-ID: <azPsLquASVObKnHO@chrisdown.name>
References: <20261105102343.311331-1-jolsa@kernel.org>
 <20261105102343.311331-3-jolsa@kernel.org>
 <af5933f4-4306-41d6-a5de-c78d1aedbf75@kernel.org>
 <ay_cEM8Cbzp4j1ZA@chrisdown.name>
 <azBGOkzK6Ekvuheh@krava>
 <azFFY6JPXG5F35PT@chrisdown.name>
 <azPFIhbC8IyWC43v@krava>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azPFIhbC8IyWC43v@krava>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Jiri,

Jiri Olsa writes:
>data is written through the file before it's mapped, so the
>process never has writable view of it, there's no rwx mapping
>and no rw- to r-x change, so it works with PR_SET_MDWE

Thanks, this looks much better to me. A couple of suggestions:

- kernel_write() applies the target's RLIMIT_FSIZE, so if that's 0 (eg. in
  sshd's sandbox) the process gets killed by SIGXFSZ. Setting i_size and
  then filling the file with shmem_read_folio() avoids that.
- memfd_alloc_file() doesn't check vm.memfd_noexec, you can pass just
  MFD_NOEXEC_SEAL instead, since one can still map that r-x.

>it can't touch existing mappings

Are you sure?

It looks like bpf_user_munmap() still can, at least, I don't see any reason
why it couldn't.

>it uses memfd_alloc_file/memfd_add_seals, which so far only
>memfd_luo uses, I'm not sure that's ok

I think so, but I've copied in Hugh and Baolin in case they or David would
prefer something else.

Thanks!

Chris
