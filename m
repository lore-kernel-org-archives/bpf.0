Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853677;
	b=zMUZ3eqRXpUlW96LLZ8SK0VpiRAZe8n84iQRNWzacG4bv50nEb/DB28/JQFBVyydnJKr
	 JFIobmmK/yPFtaXgTA15LyRIRZveB8BmfbotojDvEjj9pIbZGLdDop6wFERrxShROvG1v
	 avwkaeVYC+EDkG6A5+OslE4dUs/1ysVwD4wK9QXhCbxlOoe+oaDplLfkmaJaIFJD5eFAe
	 vpS8v5caPthnHFSIuJ6v1c0koaMNBO7Kpl6Ek2Bl3e+V8+RiOCJeJf8Z8IpDmefKQrOsL
	 2nYMd6XegL1uM2P0KlP3Og2FbfNlOakeG3hT9A5amIp9h4GE1xcHsqMRF2dbW1oRu4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853677;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=FHbnG46LCeU6Wzrs0rDbHCqzmzAkNFFVh4Xw0r1LEuA=;
	b=Cve1mwQInlMtAEQe7hKB5PBTcv3q3NbVRTIYf49SoHlCjWqJ0QOLe34xJA3m6kOcm7WJ
	 Mh/yyRPb2hZbOxSkqzN/fUM/kW8LRiZ6CCNsXlhZlUHdZ90q+/tSTr1DVpZX0dBs31MmH
	 qpmjLFZ7dHIrQynTsEWrgeJj7rBAw8f4jJQX1pKxr7MiYpjXjRhHIeCZkrLJ//fDrXxfi
	 Vj8DXOJ+M1E3u5ETovNYf5YmnD20suo9WLittr42ZLvoPqfLhQj6waTu4Y1LVYmgp1VY4
	 5wAzQmVO0cAkj84sj1VQm2Z6QhzRNq4WfHT688Id4qPF775ne+tv10UD2PFNWSSWSFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WvUEymFK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D522606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D522606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WvUEymFK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796853676;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FHbnG46LCeU6Wzrs0rDbHCqzmzAkNFFVh4Xw0r1LEuA=;
	b=WvUEymFKSKv28wl8+VdPdmNRrO+bNRFYVQitILyS+IH7kNd7Ans8JpUPwawpUQLkYdZWI0
	w1up6KhobhnCc6f2JSCJWDpYZvxxYqShPXK7eLSlPWX9dV6jILkqr1+FTkDPQPrzGvwrhN
	F3nboEDcveg13eDdLTQ0VNTegjc2b0I=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-570-iDgx0oj0OsCU4FI5tTNFlA-1; Wed,
 9 Dec 2026 22:01:11 +0000
X-MC-Unique: iDgx0oj0OsCU4FI5tTNFlA-1
X-Mimecast-MFC-AGG-ID: iDgx0oj0OsCU4FI5tTNFlA_1796853670
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DA08518C47F0;
	Wed,  9 Dec 2026 22:01:09 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 3E88A1803AC9;
	Wed,  9 Dec 2026 22:01:07 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: sashiko-reviews@lists.linux.dev,
	bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	jolsa@kernel.org,
	oleg@redhat.com
Subject: Re: [RFC PATCH bpf-next 1/2] bpf: Add kfunc to read user floating-point registers
Date: Wed,  9 Dec 2026 14:01:06 -0800
Message-ID: <20261209220106.2510309-1-deparker@redhat.com>
In-Reply-To: <sashiko-outbox-259392@kernel.org>
References: <sashiko-outbox-259392@kernel.org>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

> Can regset_get(current, ...) return stale FP registers on MIPS and
> C-SKY?

Yes, this looks right. On both, the NT_PRFPREG getter reads the saved
thread state without first saving the live FPU state when the target is
current, so the kfunc can return stale values. As far as I can tell,
core dumps have the same problem there, since they call the same getter
on current. The other architectures with uprobes save current's live
state in their getters.

I think the fix belongs in those two getters rather than in the kfunc.

> Does hardcoding NT_PRFPREG prevent uprobes from reading hardware FP
> registers on ARM, AArch32 compat, and x86-32?

This is intentional. The kfunc returns what PTRACE_GETREGSET returns for
NT_PRFPREG, so the contents are up to each architecture:

- On 32-bit ARM it's the FPA state; the VFP registers are in NT_ARM_VFP.
- AArch32 tasks on arm64 have no NT_PRFPREG, so the kfunc returns
  -EOPNOTSUPP.
- On x86-32 the ABI passes floats on the stack and returns them in
  st(0), which NT_PRFPREG includes.

I didn't take the note type as an argument because other regsets can be
much larger than the on-stack buffer (x86 XSTATE, arm64 SVE), and their
getters would each need checking for use from this context. Reading
NT_ARM_VFP on 32-bit ARM could be a follow-up if there's interest.

> Is sizeof(elf_fpregset_t) large enough for 32-bit compat tasks on SPARC64?

No, but it's safe: the range is checked against sizeof(elf_fpregset_t)
as well as the regset size, so reading past the native size in a compat
task returns -EINVAL rather than overflowing. I don't think 32-bit tasks
on sparc64 justify a larger buffer, but I can change it if anyone
disagrees.

Derek

