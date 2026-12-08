Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747398;
	b=4XlCJGR3mgL8MFQTTOsgOz2Ll/G/VTWRpTJUXXpOXsTDBHtg8n3JvOoVtpA7hSj7GfNq
	 U/cvtGrEwGtRDYUv48gjswH0PFjbZcVurLoqxkqt0pYLqtQ70Ze9K3pPuy4r2kEc3Issl
	 cQ7eNDAWvLMp3tfFGZoA1aQiBva9NU/MW3+0DmEJkBMBnCPfvyVmcsBIrfth9sCUSVoeY
	 A+fVlvi9rtMbluA3ydyWydBBBXS/pmWUCKtsVH7UBR26jI6DTA0tYP74zsCnW2EiYgKl7
	 BEBi+5Aku1cmURIx0DDn0eBPW/HVMyJdxgSi3In23IWpcRsmVjGY4SrLeojO0LdwujQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
	b=uoNZw1PyYsg2UUdLjrR3RFzxHz50/nJThtD+mDgCXf7e8LiEq5n3icnffgoyaGXD8xs2
	 XybOl8BoAbeUmkRzVXK2LC9kwbuLNDKIMsIrIi6JGN9Ac788mSr4W21ujcCtgUhIaF89G
	 r5bAniBsGJb1tehQBshwj0DwpfY8gavmVNEMXnahVQLaeiL5GMmAdADyRzZPtY/PMu8pZ
	 GF/WySA8eUUEex/h/RY0RthTjnqhRX+EI1D47t+I7UuDFntuKJS+xvD8ttVW2OTwpyaz4
	 9BsfMoKgA/ZeLVZ9A+Ovk8xb0pVXqJBU6JHZfAKQ2o/xvRDG7yw5SsFKdoN3V7yCpZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLFAglXl;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EBE606A32D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 16:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68EBE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLFAglXl
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f040c01e42so786556e0c.1
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 08:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747397; x=1797352197; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
        b=mLFAglXlghErOddPmDh41YXOiIFgo0/kjY4s5FieOB9GUbEOmhwikB6V9ugSMN6h/b
         jqPTjAXCwxvHuqdDX0TEN1Nlbf0pyVOCEDlXfPGVrCTZ0BL0xUqwycs7KwT5wm31wn3Q
         gWTzCg1EBZcblo/G45wNjrRuDMUOCvw4ct6et5cH91jyQhEgodwYKcDKTEpSXXYA+b7n
         WSw3MO/A2pi2i3B0sbirlZzq+2uEfaLTvzI0QOXK3JWvrBF49aR3lkuByxcwZP/rp1gl
         joj/yZpNlVkvTiYsvs4LbQQPULXMr3Giq32MZQFQvujeU/mphCbhR4l930Kfc4IbSvGs
         Prbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747397; x=1797352197;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
        b=CBFQSFD2qeAKjJmyD73P0gKS2HQYCmDz4FwfdAV8oXSUUWyYzH3/cf7MLvm+08iNmo
         5jPQW0yd9+pdlBmlVWaKvnR3JG3tQgGpkV14UZeLlJTbYk4cezP/OUdHG5ucBGFf1nGq
         a0QtmbO8pUJn4jhh7Ww5ToIFA4APadrkb/KDN18bq3JDQ4HQxOHtjp++mprWKreZKqac
         jFHNzSCwqPDseDr6GDdb9WmRYrAFpYlDd2gERbjGrjp9GP5IiBe9tOBXVNY3xIZQv+su
         SaLLjTEYkX52ymkyDVpiZJpLw6Ju2Q/F8MNsASVum/ih9YLuVTOv5F+OB8yeDRpZP2rK
         E3hA==
X-Forwarded-Encrypted: i=1; AL+hErFHoBzRQKJU3ukToW+Pr2jHmZF8PIkGZ8SbM89uTn7bNGEdvQ4+OBgdK+2olnZiki1GN+k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO3wqIm3DZ1Yhp1QRvH4PXEDFeGiIoYu7JAWb+OQyFpG+mhctZ
	8kbL24BtOolnHqu/SeVITd5bCEHlFI9xI2NBWwIS51peMnCJdPQT35zR
X-Gm-Gg: AZFdTZfESAfrI50+Nt4f8WHxabKNlEQhewcspNDhOSCWhNciSwt/kzXb2bYWXah9g2s
	1GmaGpb8OW1dkShDAPBvOMiPoNq4gg7Mw3+5PMvNxFHhSZVoPoRdtMgUVDJTDMeztV4RY49r+2K
	hF28bp7dU8uRAyren7InvY0on69x/a+C7mHZgoa5xCraPwDmvWyTPYO6fhCVURBITCgrtlquux4
	i+XEwIRN8n/mLyeGGtVHL4Emy18k5jCPTUQceirfFoe94yB9HrcN2KAhfYOfcONJ8lzDVt1KUlh
	VpPz633I3YZ4Rzf2v3LGpZAaCvmdWSAmIqw2krSpdwtcBgvrqOm9OfuByqh9p1GPXGHGvqKyuFq
	Y9nyc1gIrjRpRMF8Ucv/FIGWRU6yxI4zXxOn9sHbsVq4mC1/hoKKUCTLIL3svbub+fiN94TcvSt
	MHYCru4Ws2HIw4HhvixCg8f4qX6k8gE//qXIuce+4WSChzgayLbOQqrgDlgR0AtwnDFp6qoNwmP
	jhugdwEyTiYZYs0tfXVAgeuRK+Yrn6KPoiwrJMuJiyysdAGR4UZTIFFAyWe4gkOeOwJT6l8oyqz
	j/MGQUI84UmLtphb0vnXwHHpsOyC/BDbP4MG+x7ZYykf0Wo8MUPljpN22B7cah/R6hE9soGJN6C
	nHXnVQjQlNCXQaHEwZcArK0tpnVLudhkJBuIB
X-Received: by 2002:a05:6122:6c0d:b0:5f0:2b92:8ae5 with SMTP id 71dfb90a1353d-5f047d7b59fmr2393879e0c.19.1796747397242;
        Tue, 08 Dec 2026 08:29:57 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm4495581e0c.16.2026.12.08.08.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:29:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:29:52 -0800
Message-Id: <DNFHSL8MPW7S.Z3WNT9XSEWZV@gmail.com>
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Matthias Bertschy" <matthias.bertschy@gmail.com>, "Thorsten Leemhuis"
 <regressions@leemhuis.info>
Cc: <stable@vger.kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Mykyta Yatsenko"
 <yatsenko@meta.com>, <linux-trace-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, <regressions@lists.linux.dev>
In-Reply-To: <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
References: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com> <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info> <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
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

On Tue, Dec 08, 2026 at 02:26:12PM +0100, Matthias Bertschy wrote:
> I'll report it to the distribution instead.

Pls point them to this revert:
https://lore.kernel.org/all/20260816133101.83109-1-admin@ptr1337.dev/

Alban tested it on v7.1.13.
