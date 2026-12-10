Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946042;
	b=G58MCihVgoJutozv/H/OQuTgCHzOZlOnse+TRL5e7lwtSaoCbGuq5pNZVorrs4V7h8m0
	 j+zCysyBjDkWsuXK+uxBesm2LP5S8AA55sVHMQuHPzWA3W3AuDYyJKFo073tzivjyuxD1
	 ThhCy5TvoLLzrFpeBmLi7Bv2Sva8ozjbK4BJkulNLu+gY6BNEjbbCndFDZyT0E/DDOury
	 4PV00mTRHJRxTly0V2msDI/ARHm7cWIFuQj6c2eRjNaS3Rv3NxhlGQ2eicvxaReX5y4en
	 EuBOHvNrLZg+jWAtEOJQh6Jsc7vR5RgC6lHLGlwp5R2tuGXocMhbOK4MuBO34GqebjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946042;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=GIxXMCZwveDZMyuWV/Y3m+RTNTHDiebPGL9vdzkbRog=;
	b=efc4bSZn6/dENxd7cFZ721z6Jf8MJVTKR0Rsr8zfQwYzxImWU8KcORC50P+M8YBmxBpW
	 lEpQA1u9yv3i6C4HNRCv/ikEycUBjpAUW9gWq7n3rjkZxnreklZLb64accBMMtDuaX68O
	 d8T8h/EGhegU3BFMqDtxPpXdu1hOmA11wM5HQwHn+VHPcNdCa59KF+D3AuSF3FTk0sdmJ
	 oaMSmx07iuUroMqYuG3clBGV1D0aO9tscq6UYiA00pqkzZTgDZCFZ5qCx9SpwjQg6amim
	 V81YWM9nS27LVv4bI+lcEWj7Nz5ubxBnB24hz8zyYeUPnqglpHctJUqEcYrGmG80aBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cnZTAAU5;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C20AF606A33A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 23:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C20AF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cnZTAAU5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796946041;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GIxXMCZwveDZMyuWV/Y3m+RTNTHDiebPGL9vdzkbRog=;
	b=cnZTAAU55CqYeT9ndgRImui9H1UCnGzKsKH9tywIvCcAPXBlss1a5sRcZFexjIvjfJM2xG
	A3bcv9bwZs6ELwz1qIVCKbJFRzP2BLC5AY3HWJ4YY6BdQ/vy9WQOYoSORBWcNsdZRA5XF9
	SK+SFabtBHJT+BHYbWT9HMZTO6uYHLU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-499-NfRS-pw5OJe-2F-OjyBAPA-1; Thu,
 10 Dec 2026 23:40:36 +0000
X-MC-Unique: NfRS-pw5OJe-2F-OjyBAPA-1
X-Mimecast-MFC-AGG-ID: NfRS-pw5OJe-2F-OjyBAPA_1796946035
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B441019560AD;
	Thu, 10 Dec 2026 23:40:35 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E7D0C195608B;
	Thu, 10 Dec 2026 23:40:34 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: sashiko-reviews@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 1/2] bpf: Add kfunc to read user floating-point registers
Date: Thu, 10 Dec 2026 15:40:33 -0800
Message-ID: <20261210234033.2616527-1-deparker@redhat.com>
In-Reply-To: <sashiko-outbox-262181@kernel.org>
References: <sashiko-outbox-262181@kernel.org>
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

> Can bpf_get_user_fpregs() trigger unaligned kernel stores when a BPF
> program passes a byte-aligned dst__uninit?

Yes. Some getters, such as riscv_fpr_get(), store through membuf_store(),
which does a typed store, so an unaligned destination can fault. ptrace
avoids this by reading into a buffer from regset_get_alloc(). The RFC
used an aligned bounce buffer, which v2 dropped. v3 will use
regset_get_alloc() as ptrace does.

Derek

