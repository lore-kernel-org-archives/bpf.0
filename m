Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992998;
	b=1VWvaG0/Xx771M4PThRWBvJeYQlUKFrR7I5Nz/qRl50bxLNbXssAroBf96NaNFEN88ly
	 aPUO5Ghy0UKT/FVOOjzyjOVa+i1C/nVe4/eaFXnSfXRf15fOkNMOAhCEZsWzFdm6K9c/R
	 vupoz4Bwlk2bt3mkvwhTMChr/rvJKXO+wQiopeOlZxpdA9PSkajhjYExF4jkqJ/Nv/IaH
	 6drRktXd2lzjFbiKkM7PlSPiyyoAZnAiHvySpwrdOycO3X1u/KmrshI2GHAw7qcyVKYGk
	 vZXbpeb7rYs0/s99muSA3/am8TtNavA66AFUXJR9pQ/LglabHXvxPu24dD7XRvnMdWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=3VfxLl8gnRpvF+HXhSCMGNLAERNnSYIZZpon0wOiBqg=;
	b=kdXM2xclYF6wMkRbl+FciEnX0ctgY2WFBj5Sse/iJPWo3Rf5Bye8fD9OuROlrm6r+CxG
	 GO25mKCvdh41AYgSLhvf1YR4BdmtU/riN+aD026zVYHIip6HvKBpWAJ1qjkmxP7suZR7W
	 72TmlfcRUzQ9YiusgKMORRXrDbwQafdKhOhy9aufxOGMm7guovKiZogIdyQeAlNsXixWf
	 bGXBxjc0GrZIojCPNVN1M7PJ9TTkrgv21uW3M0cKxm5N7qT/wD79Ksmnq3tzZoosGhkPw
	 8IkyqdCALxi5ls9H+Iane6tlrnaNS8DHz+fetBoN1KphUkzHnIHYIPpWgO5XHgdGkcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzQzD9f3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7C3606A327
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 12:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7C3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xzQzD9f3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so592873f8f.2
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 04:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796992996; x=1797597796; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3VfxLl8gnRpvF+HXhSCMGNLAERNnSYIZZpon0wOiBqg=;
        b=xzQzD9f3GdpLiY6BXS/hs1A7fdr3NZax9c2wYmHqFvQOpxZ8SVjzDJWvn+3qMAeIIT
         7vUGCGzJldDUrxkwRE5VfpfaJbzw7YWwzE2HAKOYt53eGkISKF4yYth8nwFqfF0bWki+
         F91lscr+xaPuVYxUqKFzVs/Ppd785ejacNWikPtiuYsINRpL8qCnns0yvbqOjYQTidgM
         T0HWlL35qeLfCQmtGzo4484tKeSqAO3UeohkMZUzsmPkZLz4D7BI1Etku3HQEpnQXqOr
         LdXoR/Go0u3xmHvuBWgfXnWJBiurnALNOLI/qBdfvr77DnG1kGGFzmtBtHLD0AZ5Z3Wb
         i12A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992996; x=1797597796;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VfxLl8gnRpvF+HXhSCMGNLAERNnSYIZZpon0wOiBqg=;
        b=cTgRiCpd5otxara829a+5pGyWHf83nevTJxrAuj46i5ygwfZUxxqfgIDRVuYC9mA+i
         kBrpH2hK8LjA6iRORNzEoK5iL14qnI1V81r5jBjxWmQAqrd0GrhrovlTkcXyPzpg12JB
         GTmEVbkk5maPBW6BoVMrlVZnlWZXBgdc9w/4c248HWsjFHpchqTyFOPFTwXbrs+aqGQt
         +E8mOaDPdGHCLQWmRl02cYhykpdGFq1k0WxzWaCp/lS/Jott9eGewfGZDKJTnieQjkRA
         h6kDAGuhgSqTOoepTr9MXmV4Il9w+d0sFVr30KXD7yQelYO0YkIsGDORVWWwuGPeJcnv
         p2/Q==
X-Gm-Message-State: APuU4Z/cCJ4I/SYwTfuHUjFdRsvmsPdu8qSqENq0+L/AbEE1uO4mbWSX
	ZuZf2/4VvqU2BBzNJjdn1vQe1PjDeoh1TytEKfnhc67ya8GPP4NQ8BkL
X-Gm-Gg: AZFdTZfx2Nw4yc3QM9mh2Bi56QuOCPQFTgXRYlab+NX/wqPTmEVHMDCWWGjDdxS6KvD
	Q6Ba49IFe0XQ9AkYaUCRUzAw0ZculhO2K1gxde0U1LzalZXJTeG+7WjEYstMkL+/jJQM4C0Kexd
	tg8nRCxTXfsYAuJd/ftBbrtzpp9fj9ct3mo3XnTBKL4kY3u60lIF9hINjUGOpAJ+1a68yKVkmpU
	AJ/BTHMz9PfFbFhRHqaxgSxadDA3eByogG9HB/Xl/j+8Mfn5ZT3n6rh8x2cw5P+GvcJQUYo74bQ
	ADUgVBImU+z6ltVANhX6OxdchrFWx10FYAEFhbF8EvpB02tNOvA+GZRnstYyelGzjbQuLEYpn75
	6sb/34paB+SnwWFvkQcHbfFYpHV2BUHONPYIycxqqP9sRp+PdoCDVQvu2RL3om7TJqeYwSlPg2D
	CsbYRs7UTn4W1F9h1pWroXs1MlHqehUWnAdLEHoa8MNzgnJAAL44amQproLtH/n8UeGLwEvDO41
	ukEQ54fX1yNAn6xSR5apYPPwplzRbRDpekco7cpsz0GKNZMcSPCHLC6kwmqsFNAxP+W8hxFkUT2
	ue3b1p5I9e3zWvX7brsS105HYkuwgiKIRvq7rtB6IgYodpSw8dAGdCXMBDNlete/sATWiab5KeE
	KxeTAVbnla5Bg5jICJMqtKZEkuqxLvxvwwahSOOUZFf8XYjwR5GEC1wQSF8oIKQPZqulGKBkZlS
	w/Jg4JoiLH6Ph8LattNbUY6MMW65LeyM08kE1AjPvPyYhVnA==
X-Received: by 2002:a05:600c:4743:b0:4bc:2f11:a0b0 with SMTP id 5b1f17b1804b1-4bc2f11ab12mr16056085e9.5.1796992996264;
        Fri, 11 Dec 2026 04:43:16 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm47089355e9.0.2026.12.11.04.43.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:43:15 -0800 (PST)
Message-ID: <2c7c4e57-a4b2-4149-9b18-b35efe906d30@gmail.com>
Date: Fri, 11 Dec 2026 12:43:14 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Phong For Work <phongforwork06@gmail.com>, io-uring@vger.kernel.org
Cc: bpf@vger.kernel.org, axboe@kernel.dk, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 18:47, Phong For Work wrote:
> Hi,
> 
> bpf_io_unreg() ignores its @link argument and ejects whatever ops->priv
> points at.  For a BPF_F_LINK struct_ops map the map value stores a numeric
> ring_fd, resolved with fget() on every .reg.  A caller can therefore:
> 
>    1. create ring A, put its fd number N into the map value, create link L1
>       -> ring A installed;
>    2. close ring A and let io_unregister_bpf_ops() clear ops->priv;
>    3. reuse fd number N for ring B and create link L2 -> ring B installed
>       (the same map is still READY);
>    4. close L1.  bpf_io_unreg() runs with link == L1 but reads
>       ops->priv == ring B and ejects ring B's registration.

Agree, it's not very consistent. We should just disallow reusing
(until proper program sharing b/w rings is implemented).

> The old link must not tear down a registration it never made.  I have a
> standalone reproducer (raw bpf()/io_uring syscalls, no libbpf) that
> demonstrates this on 7.3.8 (run in a KASAN lab).  The affected code is identical
> on current master (b83b037f934e), which only adds the later .validate hunk.
> 
> Observed output on 7.3.8:
> 
>    [+] L1 installed map1 on ring A (fd 200)
>    [*] link M2 while ring A busy: -EBUSY
>    [+] L2 installed map1 on ring B (fd 200 reused)
>    [*] link M2 while ring B busy: -EBUSY
>    [*] closed old link L1
>    [+] link M2 after closing L1: success
> 
> A possible fix is to remember the installing link in io_ring_ctx and make
> bpf_io_unreg() return early when it does not match; non-link registrations
> (.reg(kdata, NULL)) keep working because both sides are NULL, and ring
> teardown still ejects unconditionally via io_unregister_bpf_ops().  Patch
> and reproducer are attached; the patch is RFC/untested-build, the
> reproducer is tested.
> 
> Requires CAP_BPF + CAP_PERFMON (struct_ops prog load and struct_ops map
> creation).  Not a memory-safety issue; impact is a silently disabled BPF
> loop registration on the newer ring.
> 
> Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")

-- 
Pavel Begunkov

