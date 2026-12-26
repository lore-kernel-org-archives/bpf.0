Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326447;
	b=q/7NizfbybCBKj693vHiZ8gCoti5jefiJjdBW2nQX0HNLu/udq2WPhY/jj2EITVyufaX
	 veRoLT8kfA7wNiAU86v6Tj/DYwpANAV5TUOHQJd5owF4RodsR0XCUmbgcCViixolTz0lN
	 eT3vJ1JxvFmvtmEmlHZwv8ZWFZUcNASSn2Sedu6JYSypo4bMjlq5ZLJqW8BO1ooV24NmI
	 5j6C0LYb1z/YKLVgExo0vYCyp3pIWHn4KUb39bBI5ypmMakw3BibPPtvZEOcnuKthyDXZ
	 uFbluqx4hs3hcepVNMeoWhvMaf5ddYLSTZMn8CWKzzPRvgIhT0n+1gLlMtbQhcT+wxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kyJyjfUM4CQTwyFY12ZVk+MPCi+72vtLFQ6AZwUBZa4=;
	b=LUVM4CO8HeN1qkXet3g3apquY95tAYlp8uo+JB8TqJpB9kTe34zcUiZbPzWwdGkqfwtt
	 wMohlXNuGLXjhvHrjrYbNmFapzQgW2h5LQq8wE0QlQ4zuKrBCHLK1LDFaTnBT1BEnCRqo
	 JWSi7oWW2gXVlNOu+ReGp2T7j00TdtkJnzjIYEHVTY2VretscBIA6j+737eLehpl67LNz
	 iazETMV8p9kvJ3bkEaAU7UWzO0j8367F8uiVYh+QFQMbUcsZuI+Qy5rHY9ukEvsmZK88c
	 jYRB90oPwEboj8489fZAGYtlqVSPivonI7ATErXhnhO9cR1RZXZBdVAsQ0X6rDXljFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=mvyTNUZD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DDD606A31F
	for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 23:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36DDD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=mvyTNUZD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so31743735e9.0
        for <bpf@vger.kernel.org>; Sat, 26 Dec 2026 15:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326445; x=1798931245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyJyjfUM4CQTwyFY12ZVk+MPCi+72vtLFQ6AZwUBZa4=;
        b=mvyTNUZDr/NU1e+pX0Gc3WpQj/4ml5sqmQuwJjQFt7Un6dJrknHxPebIdITThtV+v7
         0HyagFnQ2YO6YFgDRkPzShFI0gUBppxVcvcrZdO05BLG5ZYj1/VBmAAX3Aug9ek+4Arf
         Z81adczPJEg0s/iiNEF0COg50EFF6a0YNmCtXKxjCVZeYwzdbBXdkIMCKY+DzSQ0sPfE
         fRSIj4N6nHSV+9pxYajxtNFdySsFp9P3qRDHCTK3LnVtyCLv4w37Hf6j9YBHzGSPE6tq
         pzPMpchFIGdExXdwE4tRRp+58yhog2IXj2RzBEFcjxP1/peUEXLaW58SjYHdMsYfTJbl
         7UbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326445; x=1798931245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyJyjfUM4CQTwyFY12ZVk+MPCi+72vtLFQ6AZwUBZa4=;
        b=EjR9VdcynsM7IAmL5uNk7V/Nw7TMjGD5jfZtJzDy53bZZgFRVSbdfLs6VFiU0bRlFn
         1D1GUEHZudQMvldTvlA/P6TIopW+sPbuH+i2kSR/UWBLFp0PRVYxoC5/9YzHHyI1cVtm
         tzcLfjS2T3iK+ICcZmQlKPMdRu7uNHasQvi6npkqmYwfcY6N0sRkctlY5s+0vUedQ2XO
         Su3bkrVSUix/gOarruNnhSlejXb2vft0EXkRoXrR0wzfWUb318W4xYd5PBcKRroKd8VR
         egt/RBFPNfTGt0IXdYaRkfrFZBVEF6fQH5orpQSVdlFzjXZIdOjkhALG6gI4JRuAY+KT
         iMrA==
X-Gm-Message-State: AB4q+uGc4wQNKC/ldhfVxn2BUULWoJFUvy3ZRX69yPwwtwzwR0oHmnJh
	w79M1lLTdJgFb4vlghtSTgfdK8X6UBO0PeTIOUPNaiuYE22IFV8YMndXDfeOp+Kk8TSp
X-Gm-Gg: AZFdTZdwFkaUoDBR8i/xN7qjRFKSjQxj5HbbFWOiZS9v2Vwa1+ovpmoonew5misXzT/
	QqHaNZrV8wT+WsagmfoR0PpGvKUgCZrQNDrLv5bVOSPs41F1TGrmfDn0KHcyKF6/q/KSJ5P6/D7
	5+TXQrUB7mPytichje5MnPsMwH/M6oYH1nTMfF62YGxwv/MntN97wMFxAyUjekDikd0AplIv1Ib
	glHxoaa7cY3zYXvm2+p/IrQAgEwYRJcZa+5AGIZwje59CjnpSKCTLnXIdWOTV516sOeFBBovfOO
	Z3mv3zFJQ7n//GBB10KIAL8v8xDk9OpUjs3O1KE4p3ciNzD7v0jxQ3drHa3/mIU7RqRgMvhmqgn
	wuaunhaSKIszQPeHBaz8bExWt68n1VgZQnd1do7qiYQ5dJzJ4P3LCE7GmTk7fajuutklKhyp/D8
	EyMIuGFNcD0F1Ssvx4Z64LQb+ECZ6bTMxD+LNtSzWoJ4lxiDqfZc8ZPYcGrJaUvTEj3ygiU0pcC
	DsT48gDXYFo2PhrVGrQskjGHcOxPatsnrt8KRw5/qImLjXmBPPizuku8fBEQyB894J8PqyrutTN
	qny1UoL+J5QPs/ibeRfX4Oa7s/Pc4St+AC1BkJV0FT8Re6hGe+z27xQ9FEm7ekJivRbFlJV6rVo
	ji46ac/qB6enlwmMchzjGUVRbfR463slU0xKCZRBeMFklw5NihJqYgfoRTn6bYrvXKui2S3kos+
	xIKhsC7DAVRYftdZ5ZWAT5ROhaUILe7EAVjdJmhQ2COB390qGpOeEK3TMJQgVKZ9gwAPLkxFl7I
	0gaybCz3PPcMdR/4EvpN9pCSq1ushvewg8nKvdJolpNWCnW
X-Received: by 2002:a05:600c:a00a:b0:4bd:bcf1:8f9e with SMTP id 5b1f17b1804b1-4bdcf8e3bddmr242984895e9.29.1798326445477;
        Sat, 26 Dec 2026 15:07:25 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm598951645e9.5.2026.12.26.15.07.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:25 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 15/15] bpf, docs: Describe the length of the packet in the equations
Date: Sun, 27 Dec 2026 00:07:23 +0100
Message-ID: <20261226230723.42014-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-288989@kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-16-sebastian@sebastiandrazsky.com> <sashiko-outbox-288989@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 26 Dec 2026, sashiko-bot@kernel.org wrote:
> Do equations actually bound the size of a call without CAP_PERFMON when
> Spectre v1 mitigations are active?

They bound the size itself, but not its sum with an offset. You are right
that bpf_equations_max_sum() returns no bound then, as in bpf-next. But
max_size is the upper bound of the register, and the equations lower that
one too. With __u16 a, len and n and a map value buf of 64 bytes, this loads
without CAP_PERFMON and CAP_SYS_ADMIN:

	if (a + len > 64)
		return 0;
	bpf_csum_diff(buf, len, 0, 0, 0);

and this is refused:

	if (n > 32)
		return 0;
	bpf_csum_diff(buf + n, 64 - n, 0, 0, 0);

The sentence does not say that. In v3 it will be:

	Without ``CAP_PERFMON`` the equations still bound numbers, so also
	the size of a call. But then, unless the mitigations are off, they do
	not bound the offset of a pointer or the sum of an offset and a size,
	and they prove no access to a packet: the cpu can go on behind a jump
	that it guessed wrong.

> Can widen_pkt_jmp32() (from commit "bpf: Compare packet pointers with a
> 64-bit jump") widen a BPF_JMP32 in place without re-verifying a
> speculative path that already passed through it under 32-bit semantics?

Yes, and v3 will repeat the pass then. In v2 the barrier in front of such a
bpf_csum_diff() can be missing. bpf-next has none there either if one jump
bounds the size. See my answer to the review of patch 3.
