Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610305;
	b=luLOcN3gNeT4wweAO7gWZXHU5RTcuh3gFjcQjAxDzTpV8iwU3XfeMh15KN4rwYCtDkCV
	 xeX12IPxSUDZLIHkpRE0ofRHPzI2SQ5ab3RSV2TeLv39ye9yEIuanipeNZQZ56uCRowQb
	 zLkThmr+QdfvEA/9Ip0HAbqU5qY/3yLH5QR5TACeH5BnUaE8a9RHiYuZIhHu9QPfgXPCh
	 mw/PhdB0fP8Yl8HqN8PWmcdJhgRDLfWMTnD1KqipCcYGxFPHfWpKX7WqqDr5R7HKrwTPg
	 CSnVEE+a0fW6EiUg5z/oqRkH81O/MtPyBcb1guYRFvAIe9HToig0C+uT0tqrEWcEs8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
	b=HN8Lzn30brMILSsnEj6U/y9iraoE09bMfPIgpK2Fa6k2i8TY0FqPUKSN+GZTcGT4SdDU
	 rWAwpD/mDXKOZYgxuVRIXswPCPLfiiCs9gFryMRWAW/VjoSbMzUEtBEAQS6ApfoazF2tU
	 pVnnpi/dUEKl6ryxneEyWDhxAcuqZ48uHdZnAsewWR5AKHimxxmei8i7lUrg25oNXbNb8
	 /hrsI14Px7p+1ebeEePWToiG++uPJ+Ss5dlrH4x9IOMxAlgtOEuJJS1R64CKsnqzzQbP6
	 reoN3kQM/mIT/xqU+yqIzEr4nuASoW4gqjuer6g4iUQAf9TAHlx/waCwuNJ5opZCerQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyTHjLci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0181A606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0181A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyTHjLci
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so16964e87.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:25:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610303; cv=none;
        d=google.com; s=arc-20260327;
        b=ByacYhlHEYuYg6Wz+foiiLsnlJolU+bL4BTQoSpicHhwqErNRq27JQvz/r0vdyNf05
         2rIRroIP6PLJVb/2ZMc8zJxMb95RpOWuKuKp62fCfNM9Ga6CpQ8fBvVrq2m5jtPA+fOG
         /dV5pHNRUk+yZkH735PgxA1E2X+Qf8Igb4Ji+YD4CpPFVWVbsLx4P46M/QfLnKqUYZld
         nACvIkd+XFpwRxSmflAkVlbTulW+n0f904iQ3cIJCHX+sDaLD+s9+/NZT9Lxz2vhnRTr
         d2Kb0KMhJdvktHRHIoOyhwrJfPm6vmsBgkdHB7LP4H3R7Iq6baletDUVjbObv9RvXAbJ
         0QXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        fh=LcsyrbZzIIlx3dpB2ghRf0cd3HIf/MEbjlacSOa7EAM=;
        b=e+tLYoDYswcfapQmgvpVK/O3H3xZOITOSNH5aUw0LO80Ergfcp1/hltgs2bZKbzr7Y
         RFOAjD27StizV0+QyS+BsmhWx8EqFzaXRnnnSG1xyN5uJCY3OGUzLpYHo23jCi/VBgDG
         i3TbgdV4ZZwQQFpJW5oJh+uF+3yslx4K0j3R1evBqPhBItvoQoLslOvb7V8hwmpaPhYn
         56uIFsBgSnf6f2QV12Err/RE4d6GxcNkpqvxmkXjAUWuGAFCkQNgMvUa5dFB2TwhinbX
         KVoHFJ0xPkFNvslqJ/eBVUkRIdJ6GPYLf68Ix75S1/7CVgVIZQy1BDIYKh4xXPcTd15d
         AuVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610303; x=1797215103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        b=RyTHjLciXbun3rlN0+d7vtROxWN6XOuqVbRUNIZScI0EiAGkFl+ht9QzqEONRw2GYj
         f2KyT8KpsuXnDJ1nIJTxdMS6nyXvx+fz7b1Oi+riHLJNAtRUBKUqjlfNRtU8Q7b5EyF7
         7OFqmGbh5IjODzSVuQyUyKQjNfRYZQVuSOB8+ypPS9ehHDyOhPLoCbKtcwfPqrBySWJk
         d9zkh3L57fEYqYrCOYyUE1mFub3jbQWBozDkgTJT0qLGB2rwH0kjD1siKhjv1Yg75J+h
         NobXOYY1XMWgwjpcziDKxwI4OZR+7MEWqKRkUEziGO4TbChK7qFv3UMsGLEmfyLdj4Ar
         NW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610303; x=1797215103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        b=uwTM/YqEB8ElHIzgf40oKT5mxTIhxqvrHfGJES3b8vV9mC7ymUq8oBpbbRtVrVQKrg
         tmUOetPic/pBME+c6gifgCxPqpzPer4znbV82nExx7Bx8Wp6BbpDJ2q78LxnDDkA+j9/
         YnzSZ+0fswreGQAhELHPoC6DQoqz9hbxdD6MMtYDHyJbWnqUQLFiDsnPpZbPa8tJRHFa
         1SocN+92S6WAtvkyFpNvrfVwSYPbJn8/1YhwcsHnGbp/BfN2pgLpazdG4ZHgFU9AFIdX
         AF7OGAqt6UwzS9NQcs83PasL51KJdgfo5Qz3HhHszofe7C//YbsjnPwmq7sALOUMTPYd
         YWQQ==
X-Forwarded-Encrypted: i=1; AL+hErFuAK1+OcnrB6FDEaAJ5QkWeuU7CZUXtjYNlCf4MU53/+m9xhSp5QrpqhllmgYv8GpOjZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcAT4jNmljWOnbiLqJ2EVVYGQe2KSyCuMmV6TfELVUMax/0HFV
	tyVQjywdsXB2n5lfa5/0zQnhMZ4s/HZEkcigaIkntdv6d9ml7g2cvSjJAf8t4l0WudQFHe815b8
	roYJW2MPdBYInUK44MOAE/F75+9qVXTQ=
X-Gm-Gg: AZFdTZdqew8z4PRyGNmFfCiSeqkBdgNRI1kRodKZiNZGE2CQGEfKKAZktPFLdKSTSw0
	putk0TV35J8J/DUIphlkyUjWce7tBcV+T6GT4GM57Pgz16C2ifpgSIS1JG81JnneKWirNHMDaeT
	gEyQE108iqoZAswhHuM/k+6aOwKZBv8yKpephUZxTAEDJ/VAjnjpwARAjiDekK2xUnkmIIP6X7g
	2zruO1HK7DQVX6zkQ2nZrT7tbXIhnk6rvSpkITRk+rV+sR2z4/UdAhH8Qxq7UtwA0tiGySIZBN0
	BVcCx4iuhWjD5Oo+7ypaY9rgC8StoO+htuuNuw4APpipp9zmuzzEEsk2w8vSNRJ04d+lCxKvJwH
	vypN+WrAUwusA0rdDI38uf7ZmWxoqj6dnsunXhA==
X-Received: by 2002:a05:651c:145:b0:3a7:7ce9:7530 with SMTP id
 38308e7fff4ca-3b00de5d340mr12125041fa.2.1796610302876; Sun, 06 Dec 2026
 18:25:02 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-2-hanchuanhua802@gmail.com> <15fcad9eccb0b9759966c06ed0fa86761ee12394343897f5a94122355dbfaf90@mail.kernel.org>
In-Reply-To: <15fcad9eccb0b9759966c06ed0fa86761ee12394343897f5a94122355dbfaf90@mail.kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:24:51 +0800
X-Gm-Features: Aa3M54rY0eeVamLDrDhzJSkT2-G272bgMIn_pz_rjl1Q7C7r46oEFCg2pDcWIss
Message-ID: <CAD0eUrbvZ-kGxKtYJ=X8JWbje=SPHnj0FB+y5uSuCReDPtrvYA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: bot+bpf-ci@kernel.org
Cc: surenb@google.com, ljs@kernel.org, liam@infradead.org, 
	akpm@linux-foundation.org, yonghong.song@linux.dev, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	hanchuanhua@xiaomi.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, martin.lau@linux.dev, 
	song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, baohua@kernel.org, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, martin.lau@kernel.org, 
	mason@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:15=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
> Should the cover letter or changelog state that the series depends on
> 44926897b6c2, or should the series wait until that commit is in the targe=
t
> tree?
The series depends on commit 44926897b6c2 ("mm/vma: drop mm
asynchronously in vma_start_read()"), as the cover letter says. That
commit is in mm-hotfixes-unstable, but not yet in mm-unstable or
bpf-next, so the tree tested here does not have it.

Without that commit, try_lock_next_vma() would run __mmdrop() inside
the caller's RCU read side critical section, so it must not go in
before it.

--
Thanks,
Chuanhua
