Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243897;
	b=ImzgIt3n1dqr5UJDFTnVPrpy694vPFH6ENd1zjU4AalMFKZIFxqfGqy5axYLeDxAI6Jx
	 HEtWdjdPMuVcXJFjv1jpJrcytXXBZWIb9hh4NRX1gic+Z9lMib99Pqhav9dUIj/eWAajG
	 yXNL3GkkrTLfKYVlA/vPdOjBZha98wXNxJLlwcRXRDAbQ5nzeuOFPfiosquEy/QcgtU32
	 G9ezOZQ1DkWB0Rg9aFBwIeAO6a1Y9Kf29mEendplUVkk+u81fkO1CYEYIk24YHI8b0rbn
	 5Q5Y8EC2CvbVoPijyNaP6I/9Gb3lgXiTf9Tu88CIiqVT+OWJH9GPsFhhVMPfbugct/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243897;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=pq864e2wi8HhfTGByZghTUx23Bgx70EuIBGDi71db8c=;
	b=FjauwuJWmv+FnSDCBkYz9QZaNIAT7g5PIIy+gD0unP1zJlwudxjTg76R27mpR6natEte
	 ZixS8F/DdqeQ/M8Niz8P3uz/iWjhddEFb976T4CQs92bG0Bxi9AEKiBnZEoMZhGNeIhoz
	 0RNFRRn+FZsOnpwbF9f7XKtYGas0xFoer1o4Vg/zKdKW/492unGDXDUljkJoSVbVEzR8E
	 3T93tLhzFZI34fm/23kcc8NsmlCx8bBXNnqUuuACE+bBB5nD0f7E+56Itk++bve607RDu
	 GkW7ptGxTNUI/AzcyeNe8NJrDrfLApnVltnUWVAKs0V7s69CIdaCAPb8JpK2rB1n6XQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gxLBLyUo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FASUGAPz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7986D606A31D
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 10:24:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7986D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=gxLBLyUo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FASUGAPz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797243895;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pq864e2wi8HhfTGByZghTUx23Bgx70EuIBGDi71db8c=;
	b=gxLBLyUoM3O1ValebbTYR8KYJZo6WTLRCLUlAIs9sQ1p8YgbfuSkem267pLXiAdTZHgxH8
	Ixt2QkRx63BdfxghbgD+70PoNlNDGJxWQ0RlopG0Y83B2sFjjAhN+Ak1POuAueVTae6eMS
	iJXrTndtqvpBPxbGIP/jTecrQRKB4JI=
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-650-aMRCUXZQOheCYiANSn8LuQ-1; Mon, 14 Dec 2026 10:24:53 +0000
X-MC-Unique: aMRCUXZQOheCYiANSn8LuQ-1
X-Mimecast-MFC-AGG-ID: aMRCUXZQOheCYiANSn8LuQ_1797243892
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so1872119b3a.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 02:24:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797243892; cv=none;
        d=google.com; s=arc-20260327;
        b=ssv2CX7HRYbBCIK+F4yDuniV2jr2ue0tfRd3sLLWoSXOjGAcBNe5G1FS9qEIhM3aFs
         1SeBPCutR/y618ZxUfSKy1HjH4PfJwBtTu6VBsHNkWogbgbEgQRoYHB6u75gAhCyrTwO
         sXUUOBBlEvbex++Vh5atsWv9Xz9zEaOISzd0IX48asCNutwAxrpFfGB0eQSuwyvA4Alc
         XXvqHTiFzqgrtatctlw9mWOibUO8+1wVBruSBMqSlFxZRJWbGf66g9/TMncy8beHa2yV
         6s13DoFXM7p04GCqXvkoNWPcsASLjd9JJMDVNnvN2qPYLSQEllN+Qlcde8DVqagIyroE
         aDLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pq864e2wi8HhfTGByZghTUx23Bgx70EuIBGDi71db8c=;
        fh=jYCrwtcicSJES1F/kJ5Me8cLHP8UiejZFlRS7Bqdafk=;
        b=E/n61oK8D6bqCy5F5HxiepoByqCwulK2TpRNXUs+AEbE9lLwmUoCgGMKtlQ2vRxLtQ
         TefJJ7I1snrDfrpRb7qPcTE8uOO5IiZBVS6xwAvxzVWQtk/zDtOQyNq/GSwpNV0GClKF
         r5gTMXJMXUb09d/EXEFi898bgMs/1SI0rXKKltdylaw9ckUv269FjLDQnmTTRKZStRAq
         ubr/KUTV4w99WN1DGU6CEOnjJx4SfZf3bwCF+FSZ5pnfYdZRpUMJtkKrGIPtRnTC5B7A
         i7be6prYExCMsEzTYdOHbYiAKm/HNhDQqsDfNgE9PgKg3o3z9BgSyie0LW8+LS8hj15f
         9UJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797243892; x=1797848692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pq864e2wi8HhfTGByZghTUx23Bgx70EuIBGDi71db8c=;
        b=FASUGAPzuiZlreTBelFy77HMBKOufR697oziCiZjanTf1XGqXa3YDvvEJakOL8uiGg
         zA0JOAMQmKx46enUSRb+rRKVAgkSlBMaVvS+DQM4wcd4zhqei+2owsOFhbes3MDBmPti
         O3SZ8+n9jlyAytPREaInP+I0udpY6jH5+cWzK5f/htfXUkEAQd9PKq4f8BbnKBwcJ9G/
         1iqemm2p87fam2oMxMZTtL6R6trrbLIMi4nSTHf3JMlbKobkwXV53ss8hbF1vrgWQzoJ
         0eAgr0etEj0LEYvIK/bohmgPnNC8No70XBnEp61kW4csrrkiG6xLhHZF+cDc1O9Oy+Mr
         rRuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243892; x=1797848692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pq864e2wi8HhfTGByZghTUx23Bgx70EuIBGDi71db8c=;
        b=gVjuy6tdsxtKwdwJBSxiU/cii/qsOqJzoPHaMCnLsNeSgSzpiPuZlBdF0QAe2X2gkz
         ktcuj/xY55GbXm/LoSVBKJ7n9X4JlBqXouS3p2IbSoiZxjvqnTTT49KVDaodhGU0jaia
         r5Erk2+tBJXQbWUknG3ILoNm8jmGA+/A/aibNJ795jOHe4M/b1f37qyR1PpbPt+EVaFW
         h5Ph+er0vupevchC/c2ju0jGr2XZVgW7+7h6eyRqJEt8Ecb2dd6rnkQsgztgEE+x3uaC
         6Ga7J83bVOqHKrFUGOsVQDtRrkM4oM888YVZVnn5Bb97uGS9TxyV32p7/q168iuu5l4X
         TWWg==
X-Forwarded-Encrypted: i=1; AL+hErGVuF24DGKI5Aylx/L+P5Crh+DlHRGqJeAd62Vq6oyHE7TEeTK5UidbYx4AbH3vqmjfFgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7yUQdpU+IaBF4iCHEPToPzns41kDQe38/lm3k8B1WKzcP1R1R
	Ms4MCQpBzYDv9pEBoPTBFhoj4mipRBZjYFsCpnd49vEClCShOiSD0Tln3YMQ8ieeA1wQq74hTGO
	JMp2FURmEnyJWhYRZE3GSPNd7OfEuaZx9YZc8VYq5FjG1y1ATGRHY8sHoWjI+nFxI8feJLZLzZJ
	qXaW8VApn9jD4epBxk9LJTuRIwMPf9
X-Gm-Gg: AZFdTZeTdjLC1Wp/sAxjuvr5rH5BhGT0Ae30TOVPsuD+9V9nw0AA8XmWIWcNFWJ7gU4
	66VQm5AEmPyNtjxzVxONk3diOtJBZDB1KqQFjzQF9NKc/j9KLv8iwGmSh1ZsfVftKdhNVOzQ/wV
	WXNY9q7jb0hrJCEFQuVp28H7O2dEgfGpYY66y+0WDvObEEvrAhjeec72QockovVTTGEm4WOEUn5
	QP39Pd9q7wC072BrRw8iwSZaw==
X-Received: by 2002:a05:6a00:a804:b0:884:831e:d0e3 with SMTP id d2e1a72fcca58-8e945cdcbc6mr4052221b3a.17.1797243892102;
        Mon, 14 Dec 2026 02:24:52 -0800 (PST)
X-Received: by 2002:a05:6a00:a804:b0:884:831e:d0e3 with SMTP id
 d2e1a72fcca58-8e945cdcbc6mr4052199b3a.17.1797243891643; Mon, 14 Dec 2026
 02:24:51 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796999810.git.vmalik@redhat.com> <32465d9850ed0b3bf1a32dcca6dc3657b4efbb68.1796999810.git.vmalik@redhat.com>
 <DNII70NNQ3TZ.2JAR26TBGNRTP@gmail.com>
In-Reply-To: <DNII70NNQ3TZ.2JAR26TBGNRTP@gmail.com>
From: Tomas Glozar <tglozar@redhat.com>
Date: Mon, 14 Dec 2026 11:24:40 +0100
X-Gm-Features: Aa3M54r_ge4U8NR7i-q4BavWBIBbzeAQSrNjV5O_dfVMRCWp4MAcbnVQtluVYlk
Message-ID: <CAP4=nvQ5dgSiZPsM858z7v+Tpj=F8YYnh3Cxnzb7ycF+862vaw@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Flush branch predictors before
 classic progs on nohz_full CPUs
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Viktor Malik <vmalik@redhat.com>, bpf@vger.kernel.org, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Thomas Gleixner <tglx@kernel.org>, Borislav Petkov <bp@alien8.de>, Peter Zijlstra <peterz@infradead.org>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, Pawan Gupta <pawan.kumar.gupta@linux.intel.com>, 
	Ingo Molnar <mingo@redhat.com>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Valentin Schneider <vschneid@redhat.com>, 
	Anna-Maria Behnsen <anna-maria@linutronix.de>, Frederic Weisbecker <frederic@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alexei,

On Sat, Dec 12, 2026 at 6:27=E2=80=AFAM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
> [...]
>
> In the v1 thread you said it's more efficient than separate packs.
> I don't think so. A socket filter does IBPB for every packet.
> A seccomp filter does it for every syscall that misses seccomp cache.
>
> Let's give unprivileged cBPF its own packs. eBPF never gets into them.
> Then it's enough to mark the CPU in the epilogue of unprivileged cBPF.
>
> What a nohz_full CPU pays:
>
>                             today       v2       diff below
>   ------------------------  ----------  -------  --------------------
>   eBPF run                  -           3 insns  -
>   unprivileged cBPF run     -           IBPB     1 store
>   cBPF reuses dirty chunks  IPI + IBPB  -        IPI + IBPB if marked
>   cBPF needs a new pack     IPI + IBPB  -        IPI + IBPB
>

A real-time workload running under nohz_full tickless should not be
interrupted by the kernel while in user space. When running inside a
container, syscalls during the workload's setup phase call a seccomp
filter, which sets the dirty flag. Subsequently, the nohz_full CPU
will enter the real-time user space only part, and will receive an
IBPB flush IPI once a different CPU re-uses the cBPF dirty chunks.

There will be only 1 such IPI (unlike the current state), but because
it arrives non-deterministically, it will disrupt the workload.
Penalizing every cBPF run seems to be the lesser evil than the dirty
flag approach in that regard: it brings the IBPB flush IPI count in
user space to zero, and nohz_full penalizes kernel entry regardless by
design - so that is not that big of a concern, I believe. About socket
filters: as far as I know, nohz_full CPUs should not be running those
in a properly tuned system.

> A new pack does flush_tlb_all() in set_memory_rox() anyway.
> bpf_mt() can migrate when nft_compat calls it, so the diff pins it.
>
> No need for unpriv_cbpf, the 2nd static call and the exports.
>
> There are no numbers in v1 or v2.
> Pls add max latency on the nohz_full CPU, before and after.

This also raises the related question of how significant the IBPB
flush IPI latency is compared to the pre-existing latency from
BPF-related text poke and TLB flush IPIs. There is parallel work to
mitigate those two kinds of interference by deferring them until
kernel entry from Valentin [1]; assuming that lands, the dirty flag
approach noise would stand out again regardless, I assume.

[1] https://lore.kernel.org/all/20260505082355.1982003-1-vschneid@redhat.co=
m/






Tomas
