Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796457469;
	b=bzP86MGNf+M3xdWby/YOmh2V6dEHRVc+O1MveeNyiKupkdplr/ODLTnxI2Fb1Eocb45W
	 YxVeTjp9t6PaRtJ0buMwx8w+9jhy72zXJNwXPLisvxrGolUpeJMeaXtjmbkaXv51OCXFV
	 yKcaD5fNpHOnSZ1I8u6DDogbfBD1ycrCuxI6/qilBLELHPabK8mtS6MPXr4N3ks//WUjr
	 jt7FMVux6ghU4SLCfhGl86cp2MnqhHvnMdG9qZtpMpQIJ56NO3/3jVfZd0xCJsNaUuxh0
	 8+OTznsjZsF1fcqPHaqJ5D2ZdN3q9Okfa9xOhO1wdZwceP7TxIMWydGx85GU57ZS31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=/X7HyVIYM4Bl78cfCR96JJVefXPyaOGQbzYKmvUdvrQ=;
	b=n9AKwhAzlDogVj4Yut/X8mRYSPEOb9uarkn+PsmT5s1qmSg9kkJRUPZb3ohZ2eHQk1A+
	 y6iNJG6hmWnlf9x7aoPy2TUq4cM4fS2Ky7F6nWLdLnNPRkWvIpoG8gfx6bPXxrJO3kXsX
	 d3f0vCXa4e2pBx5kdrDC9QWmBjC5/VVH1dS0VM80mUyN7vRz02i8n7mbuaaLmgvwuyy7G
	 n/DXZ1GoLMPbdiOSgpEyh1cIdrn10qU8JzCk1OAv8cfthWaCOgBSgHSWNYzwUpMXleMOE
	 8TuuyjaxOCOlHhyXSdpwsqBNp3jDpJ4X1vP/B7d6JDx1WAzv+y+0Uj2gQo3qpqcmW9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTK2En26;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FBB606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 07:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FBB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTK2En26
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so1024117b3a.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 23:57:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796457469; x=1797062269; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/X7HyVIYM4Bl78cfCR96JJVefXPyaOGQbzYKmvUdvrQ=;
        b=JTK2En26PwhNPq+Rp6lKKw5BEPVI4/NjqXXQ4Bev09Shix9TeLT3u3H+BrBwhG6JQd
         IesF4xf4Yr0t/tVKPhTfim8DoQsi/s/cufDqQLRWu8IVa/PpAoiWIM2SGAmxIq4b5EQA
         H+hCUShS9fZmMFsuPEUoXBKexCcuiwSmH21Xev6v0uIyfXeMrlU4RsUDfmx2QvmLxBk3
         Nw8mcGUcGdfmacM+pVBOdT5DyqzeDdYd/YYUPzojKwM7UgEdgwE4t8JNFr+hlm392glj
         An5MSA7UoaG60vDjW45U45BGdQkaS1RJn8kCU6YFwjvGvCh5g1ewt3x6gc0vENIB6x2V
         h20Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796457469; x=1797062269;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/X7HyVIYM4Bl78cfCR96JJVefXPyaOGQbzYKmvUdvrQ=;
        b=zsxKsUUl5tmQAElqzhve84Hiv4qZh3HMOLohtaX2/rztMgBmvEJ9X5CTK9Hb4yTwYP
         65qS8upG4a8kmMH+HGqEHvqB0p+N+9pTVkwMnNbVpSPUxvfoWnKJ2kFojFK3ALU3EoNt
         f+98MCIuSVcGYO5JuhvG+NBzZLVi7hAEU+ifVd3OgYAefk5sXQdMc91H0JPH9+WXlQl5
         6q1XMz7PHrtkr+HyIuv0QauitHmDzx+osCjVTpnvGvA0T/Cn01OianKXhm3uWSwFQg4Q
         Ma7PF8VUdJUA06QZ/p1AHC3pwCPhc9Kj9nTO7o/ikYB4q/G46I4/LAaLsEFEvX9MkdYA
         t+ww==
X-Forwarded-Encrypted: i=1; AL+hErHdZSsks5fPXMMlgJ6KeqjpFuBHIocqkZaQ49SMt95BZlB7o0VOa2peKLbamTdLJ6hSUOE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJDaYSDiBHwBFz/ig/STGselD2/NL9ihGApQNZYzOkZfVWrDZZ
	U8UmWp1xYJ+URgFgIm9gz7OSIU8hPOegaXSZvS62cOWogF6x+MROIygd
X-Gm-Gg: AZFdTZdbN6sbhpkHI753W9gaNt8MfgcHSpHjd6iSfsiXqYWcMsI6ypR90tyyiaJWNcc
	Y3ipy2375k9d3+KFzLHk4VZDlwYdskiXOabffuo9i3WE+VEhx2etD3xqI0IGu+iXgWyY/kV6DSJ
	5KK3QhnL+w3g8IFtP1u9cWPzC7MRDIlHm/jswpezY5Gd+413O1G5LUjfdy8rgoyXAJrkad1quv2
	/t39mH1dmo1UQkeOcbN36zDquSxOir3KzULLQABa2o+cty2koyKO1cjk5fM8spmHloZ7v8II6qP
	ySrWDSmL3/EZixMvAu9lZ3Dqv+XRyvNaci1merQoetzqY+/SkpYKZg3Q+HEMXIJar37xv6FXIjY
	z7fEANQ8OUL9pJ7r/txCcsThn0bYVSmodAjFWV6eglEtYoZCnBaJd0LrHEzmRAGlU/k4EQMmPUS
	GsGWWN1EIFC1h1xBRNMVdctUXG3QG9I7EdAQm5X9QSaNhPo+3r6xzWSyPCatbscV1Grl7/PP15V
	jxAEbDDeftAXm9ppnc2Ood1arLrJMfbWp48vgIPnwUBKyOYnzNB8UzwzndQ8eQOSlyklFqgF1et
	mH+8A89k1bjQNiL82Tiza2d6VNvWYW8amz+QnQ5J+phtKRDjGt+hykjFNk9qVCYcyC2+g/qsJGD
	SrALUiYJz1CEKyTOJcyxakz4YtO+vpugBiBX1sOgVC3lzluv0hIpBFUQ=
X-Received: by 2002:a17:90b:4b81:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b5e0537a4fmr3990912a91.3.1796457468963;
        Fri, 04 Dec 2026 23:57:48 -0800 (PST)
Received: from localhost ([153.61.198.249])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm357952a91.0.2026.12.04.23.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 23:57:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 07:57:48 +0000
Message-Id: <DNCN0VQE91S4.1A02RFZ5FIJOX@gmail.com>
Cc: "Song Liu" <song@kernel.org>, "Chris Mason" <mason@kernel.org>, "Xu
 Yunxiang" <xyx2021@mail.ustc.edu.cn>, "Amery Hung" <ameryhung@gmail.com>,
 <bpf@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3 1/5] bpf: Don't apply the trusted field
 lists to an RCU-protected parent
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Christian Brauner" <brauner@kernel.org>, "Justin Suess"
 <utilityemal77@gmail.com>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>
In-Reply-To: <20261118-abkaufen-gelackmeiert-ekstase-0dac03c1cff0@brauner>
References: <20261023212041.884996-1-utilityemal77@gmail.com> <20261023212041.884996-2-utilityemal77@gmail.com> <20261118-abkaufen-gelackmeiert-ekstase-0dac03c1cff0@brauner>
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

On Wed, Nov 18, 2026 at 06:41 AM Christian Brauner <brauner@kernel.org> wrote:
> On Fri, Oct 23, 2026 at 05:20:37PM -0400, Justin Suess wrote:
>> untrusted. Add file->f_inode to the __safe_rcu_or_null list: inode is
>> RCU-freed, and struct file is SLAB_TYPESAFE_BY_RCU, so a file read
>> under RCU may have been freed and reused, in which case init_file() has
>> zeroed f_inode. The field may be NULL and programs have to check it.
>
> Nope. Inodes aren't guaranteed to be RCU-freed. pipefs does:
>
>         .destroy_inode = free_inode_nonrcu,
>
> and very very much for performance reasons. Plus, destroy_inode()
> returns before call_rcu() if a filesystem has ->destroy_inode() but no
> ->free_inode().
>
> So a pipe inode is freed right away. And because struct file is
> SLAB_TYPESAFE_BY_RCU you can read a stale f_inode out of a file that has
> been freed but not reused yet. For a pipe that points to freed memory.
>
> Filesystems don't guarantee this either necessarily.

That was my mistake.

Justin,
i'm not sure what's the path forward here and whether you're still care.

pw-bot: cr
