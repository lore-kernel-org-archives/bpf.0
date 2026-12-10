Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946044;
	b=PMZ+NeH9oMq18UcD+KS162XjhmDjFL+7tBX8f8qwmNySbUVMtyHxYDAOA+7ydmW6L4SO
	 wDR4lnPitixC45W+L9IMmXNKcFftBfONLHasYmY3VPz32nrYlaF97IcuDVpTkzOlagUG1
	 yVvu4xtANE/z6YPB5CacHuV8ZDHm8lcObEFLeogalhY2Dz5hV1Zvj64P0/rrQFpidO0UK
	 J3nJEO7CDMCDv+Bc4mDMI2vtkYcADBiqXXlJ25cPMT0LLzp+Jevx63D006QSNwf9Fu8vq
	 /Tb/wc0wI5aXs45F+8m8bjXrNSr5RJ29dHzUyzsD/MKEvPbfu98tfHx7uUB78DTzpig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946044;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=ro4gQ6nV36lg4SCW0gd9JPh5pAH37FrgKR50aYFQIFo=;
	b=uVxz4hkk+uQ+RVIgiZPL5bZCPz+CLG5ot7r0++RETlb/xAbHMl64lJ/3VfaPW/T0MnHg
	 JnAo6XNeLtheH75Z2+LEYEwmaAJ/7U2P0EmwZ+y7em1wMRYkXespu3RDUnoaD/3queZoj
	 9PPF/g7/Oe3GiOZGCjZWtuUTn4C5gyc16MUofJONcPh29RpIb+bw9opq+DZpx3TxnKG4f
	 jLKIHttLxr4dnzT9A+vxxM6JaCRyJdcqzLHOlr2UZr734JLXsTOdTbbvu3d9VQvUl/HMf
	 uglTNPoVmaLwLkJEEa/QCVORQj9n+tiLXpkUXOs+c6agSO7Wb9i7j1R1Rjo1L6EGuwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZA4+mWZI;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892E1606A33B
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892E1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZA4+mWZI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796946043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ro4gQ6nV36lg4SCW0gd9JPh5pAH37FrgKR50aYFQIFo=;
	b=ZA4+mWZIM+YGUCU6m5aEI+7+I71ReA5dXzNRQhd5It22LMPizfJ094SQ+xQXluQJ1+irKr
	z0U5o6cZavPyeJvA5NM+gpewY0kC0HXh4YyV8kejDG5GvZX29oyrvNOAHzCAOg8DLDI9Wd
	CK/UDeu3rVoh+6lMLPfdcOfh/XoZPvI=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-584-UHQkeZpRPsiuXp4Tt2ukDw-1; Thu,
 10 Dec 2026 23:40:38 +0000
X-MC-Unique: UHQkeZpRPsiuXp4Tt2ukDw-1
X-Mimecast-MFC-AGG-ID: UHQkeZpRPsiuXp4Tt2ukDw_1796946038
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C9BE41956096;
	Thu, 10 Dec 2026 23:40:37 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 049C81956086;
	Thu, 10 Dec 2026 23:40:36 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: sashiko-reviews@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 2/2] selftests/bpf: Test reading user floating-point registers
Date: Thu, 10 Dec 2026 15:40:36 -0800
Message-ID: <20261210234036.2616538-1-deparker@redhat.com>
In-Reply-To: <sashiko-outbox-262172@kernel.org>
References: <sashiko-outbox-262172@kernel.org>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

> Can subtest_async_cb() observe wq_done == 1 before the stores to wq_rc
> and wq_val are visible on weakly-ordered architectures such as arm64?

Yes. v3 will set wq_done with __sync_fetch_and_add() and poll it with
__atomic_load_n(..., __ATOMIC_ACQUIRE), as the ksock_wq test does.

Derek

