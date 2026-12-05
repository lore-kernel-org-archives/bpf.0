Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492787;
	b=ekdeU/xQJlrblQlUJZh5A+PHXGLF9m53XVPe9M3bL5aS7Ird/TWWUzpmalLV+oIfLDvl
	 2xzckIKFeupWoXGC/wxwBJ0vAh9CRgYUStKrivttaWbOwedObYF6NcNsWedj4/coipC/t
	 qKKu3WVyc2heroA+1HxP/f0yA7Y+O25/vmNiyGwqbMTSjscbPhI599hboju64T7KKED8t
	 lumJsyVoH2uHH1wOmkG4sgjZiS8Ivl0g5UT0mL58ihYVVURWOXlkx0aWJxmcsIvhfVkkf
	 6mzdDCsrwP8TQ3I5rO83z+LAfwGa6gTBvKWsy9jaDp/vbqOwoY3RGON604bSREaEdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492787;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=IjnZlV4yT7zKFV/Ah05w/qqn8DUqr05HISrKG/cT8nY=;
	b=hqBfUzMBaTFltS+p8qqq2tsm+OHmwxAywCOah947nzCm3UoNZtMidbIIn0PuVCUl0354
	 gfpBXlVY6CUWs4xipfMqmp/OSNdbY5R35HONbnt3t5s67Lv7GeTw99PYlnP2Df5mSb+4p
	 OdcczVGIYAhsCg2ybC2kRHgzkZdDzEN+CIRMTCTh134CT+Iw6lWRzeq8ylU3i0sGD292g
	 oeTHvlwYpxfFpL1QlV7j7oEP2WZA6b+PkN1o5u4UlORYIC5VAofGaMM9imZhtyRH281/V
	 v3/yNcEhOaqqTzDjm/S3UNdJOKHKaNClmLbjQNO6vjnQZXE6PvgpO5YyvAyuUQCCaOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6nHkpmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3644E606A31F;
	Sat,  5 Dec 2026 17:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U6nHkpmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 813D61F00A10;
	Sat,  5 Dec 2026 17:46:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796492787;
	bh=IjnZlV4yT7zKFV/Ah05w/qqn8DUqr05HISrKG/cT8nY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=U6nHkpmA6IZW4dwhYZsTc6N+bi5HBM2rvgRAS6Kfbd4DHM7ZqD2hYzsAQ/BMP3KLa
	 05RlABkNNUrp5RC3O7DbiB//2hGjqRXeQrkDm8o6tg3v7ZB9TgJVC+c0DVhk0kh6W1
	 V2KM/Ww1br9I5Wx2cAykUW7xSPCfzFy4dycGriPTAnDH0loDx7qF0yHCu4xKpKKKLA
	 5i9p1fcTzHN/Y2sMldDzc2ctmSgazvtG2ewFuVGVWrUSFzzF1V75uneOhRYFqx2NOD
	 mwpv8m1BJ4Z0EIZdcs3alGWzZa1xdz5D4LEYeCU4uQgk9hOZUf+bHZ2jPe4z9m3/bU
	 zWN1DKsq8Rg4A==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id D17EB780043;
	Sat,  5 Dec 2026 12:46:25 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Sat, 05 Dec 2026 12:46:25 -0500
X-ME-Sender: <xms:8U0Uaw8CAepBb16WwoPWYg4Ui2nHhjg_oYyTTh1MRpTrGFf7eq5WCg>
    <xme:8U0Uazguqk06CUgBa0hyGIQyyD6xmZDd7Tj5Vli-G_Gei6ycXx5TtETdKYzyfm2zn
    NDRTp1K2qtrzDHNLrkvLAh8j4wBUcvlQGd-5txA0g-_Ya4GzSsYiNkJ>
X-ME-Proxy-Cause: dmFkZTG0vwY2b0/ioHEj6u9CHTDsLAySQO+F995SdCvq4T7xafyNX4yclEQ9NloaNPU3Qh
    P9K/dn8XJycuO5hl/ZBSnp+pw/X07pdKe+/1TeAJFJGFDc4VVs4J0UJboR+4qp3N9BQGT2
    e6rn1toy1tx5Xo8rqsu3rlYtH5VOnoR24xjU9feSVXOk3uoK55JAOTCZrZ60CLe+aPAukF
    cQZDLkiCdHKQgOQVyyKi6iRtKzlqLLfENb1w60GTkDgThrk7xT9/8AXvNCnwadUMe+WSmn
    YzUTq7aeVuzqorGwnE0tWjx3/3CN/+deoJggNvb4xBRLTAB3qStpRY2GsQfhCh4/hARit6
    FO54brbauXVF9XPLDJA39u3kuVanuKedmUelVR6c3sO07ms9pq6FSPK2352/+t45nhgK4n
    uCcpyAc9E9CFHoZ7v41ibsVU2C92akDSyArMoSbLNinycXChEngzWyxb+iCIHRB70raFse
    6SpiZiqhOjG8fNrkIC8TCVTQMKuyZhATBahPUnqh6L3f6HCNXYgiOwW3znIgzCo0AUvZQn
    8fAQAcaEG4I2THRWA42paSPhYTVBDGe595kuKcVM4Csn6ZKOdeJU0L8HQEKYOzFGsCalUH
    mBN7PBbziPdy0PpeUkOHdtXBfV6NyIEigN/a7fXZOGYv75GTKTQMjlhHvqRw
X-ME-Proxy: <xmx:8U0Ua35-thEEWBUbHXMORxpgvuBsluCYpmjoxXt_6HnD4k0qiUklpA>
    <xmx:8U0Ua6jKIK6PsoHTNBssknsMWyNsnV9zAZVVDbasbVBX5w_lPLHFjA>
    <xmx:8U0Ua13LIexoRDQGc1OEdv1YFuvtG39tBp2R0lnao_4iZxyCwDsvYA>
    <xmx:8U0UawXx_NiHytSlji8bT5yJh7jYFYrLiZ449JxILFXqD_TE-BcJ4g>
    <xmx:8U0Uay3VwDQN5tvYz_bCoLiMaLd24B8EcLzkwXZy76sAIVW6BU9uaXSx>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6F364F60088; Sat,  5 Dec 2026 12:46:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 12:46:04 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Oleg Nesterov" <oleg@redhat.com>
Cc: "Nickolai Zeldovich" <nickolai@csail.mit.edu>, brauner@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org, "Felix Kuehling" <felix.kuehling@amd.com>,
 amd-gfx@lists.freedesktop.org, akpm@linux-foundation.org,
 peterz@infradead.org, mingo@redhat.com, kees@kernel.org,
 viro@zeniv.linux.org.uk, jack@suse.cz, tj@kernel.org, hannes@cmpxchg.org,
 mkoutny@suse.com, bsingharora@gmail.com, eddyz87@gmail.com, memxor@gmail.com,
 yonghong.song@linux.dev, martin.lau@linux.dev, song@kernel.org,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 sched-ext@lists.linux.dev, cgroups@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Message-Id: <1796489438.1.353697.0@kernel.org>
In-Reply-To: <axQ02FJTsnV-P6jA@redhat.com>
References: <20261204233428.14861-1-mason@kernel.org>
 <axQ02FJTsnV-P6jA@redhat.com>
Subject: Re: [PATCH] change next_thread() to use list_next_entry_circular()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Dec 5, 2026, at 10:59 AM, Oleg Nesterov wrote:
> TODO: we actually need an list_next_entry_circular_rcu() which we
> don't have yet.

It looks like we don't need it if check_unsafe_exec() uses for_each_thread(),
like in patch 2 of my series.  With your change, everything else that calls
next_thread() holds siglock or tasklist_lock.

-chris
