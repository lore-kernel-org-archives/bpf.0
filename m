Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853674;
	b=D2Ag4xnF9iauQQF4oek47PGlz67381xNP0ZrgItJS+RdyTO47ZfjsI4lEOzhmsgtoAGq
	 89EEClN7g09KmKvU1ghaKakb0gx1TXefC0l/uUeu7zawqn+9YO/4FGuHYw1WVpJKCZEom
	 2bf9RdyqZvVsytgfdbrb9E/nPgTRaQhFE+oQfOfBUW3k64Pi2fkUZJaoki5RPd87ZcPWi
	 5VqUZaMlh+lgHNbH67YsqZWXa2PgKkot4+8hHDc+zLzrLIkqf40F19j8ajNSI1uEkNU5D
	 isxr1Vrc+zIUZqD+kHC1ohKs9C29iKaJTjnbiGuaJNTXXEl2oAU6kAOLwSuo7PM6/og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853674;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=bEfgYIREMmbysG3qFf8rKW0GVyncUc0x6pY54w6YXjA=;
	b=tOWpNaxhTholOKtHXnOsdRCT6YNgKXUcSKfUci+Ip4OYCFv3sMrNle4RspzmfFZb4hWk
	 KRTayabQjposoJacu75I17zy6KfvTN2ebjqNtjLzT+h2WAlS1nJOTCu/x16QqpVMUmOrv
	 tFIgptkvXICLbAwzacL1LItRUZlzCqJAWstb6NxZx0Y2GAxvsxQ74AhRSsrTMmR1Ts9ja
	 rGeZd5b0LCX0ZD8Jq5w94QpJYIFbUPbIUh62WMskCi3adsc8DdKLrJ4MzapdXeLv1jcYI
	 nGyVe3pU2OVWEnUKMhi5/M9s9lmlrhBu5ZFESGczakj/wwZGeIAdaDnu8Yy+aQiw+NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W4zTh6AU;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE89606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEE89606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=W4zTh6AU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796853673;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bEfgYIREMmbysG3qFf8rKW0GVyncUc0x6pY54w6YXjA=;
	b=W4zTh6AUJnmxaqSpm93UL+1TV0OOolbdzX9jJegU/b6IG6fA65t5s9irG7bpajXSaOudwT
	XJVhkXLLKxIxHIGNbjGzklstaFXR9+gh3CXjJaGGKVuUApsVrV0fJSfs1QgqcH/a6STV/X
	iFBRHmT0lJsLJCS84T4CvFJqedUtaj8=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-554-pyNbtEq7MQCrUr9Rf0fdWw-1; Wed,
 9 Dec 2026 22:01:08 +0000
X-MC-Unique: pyNbtEq7MQCrUr9Rf0fdWw-1
X-Mimecast-MFC-AGG-ID: pyNbtEq7MQCrUr9Rf0fdWw_1796853666
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DE74018A8392;
	Wed,  9 Dec 2026 22:01:05 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 58D8E195607A;
	Wed,  9 Dec 2026 22:01:02 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bot+bpf-ci@kernel.org,
	bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	jolsa@kernel.org,
	oleg@redhat.com,
	martin.lau@kernel.org,
	yonghong.song@linux.dev,
	mason@kernel.org,
	ihor.solodrai@linux.dev
Subject: Re: [RFC PATCH bpf-next 1/2] bpf: Add kfunc to read user floating-point registers
Date: Wed,  9 Dec 2026 14:01:01 -0800
Message-ID: <20261209220101.2510295-1-deparker@redhat.com>
In-Reply-To: <45db8aea6a5cb47e13a4c0403425de43c68b1c3b700d722ee6412e1405357a38@mail.kernel.org>
References: <45db8aea6a5cb47e13a4c0403425de43c68b1c3b700d722ee6412e1405357a38@mail.kernel.org>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

> On arm64, the NT_PRFPREG getter called here may write current's saved FP
> state without holding the FPSIMD context.  Is that safe with IRQs enabled?

I believe this race is benign, and it isn't new with this kfunc.

Core dumps already call the same getter on current with IRQs on, via
fill_thread_core_info() -> regset_get_alloc() -> fpr_get(), so the gap
between fpsimd_preserve_current_state() and sve_to_fpsimd() is reachable
today. Current is in the kernel, so its user FP registers can't change
underneath us, and both writers store the same values.

If fpr_get() should hold the FPSIMD context across sve_to_fpsimd(), that
seems like a fix for the arm64 getter, which would cover core dumps too,
rather than something each caller should work around.

> Should the kfunc satisfy the getter's precondition on arm64, for
> example by not rejecting IRQs-off there, or by flushing the state first?

The IRQs-off check is there for x86: xfpregs_get() calls fpregs_lock(),
which uses local_bh_disable() and isn't safe with IRQs disabled. Allowing
IRQs-off only on arm64 would add arch-specific code to a generic kfunc to
avoid a race with no visible effect, so I'd rather leave it as is.

Derek

