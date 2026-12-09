Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796853678;
	b=1Q2qyhbcldaRCOzubpJk5zeVh4BNEZ3EXkfxL3z0o/gUHdGu+UnHIdPenXRudIweBWp8
	 88VytrTqPeG/489V2/iSSoo6+4VEZDUZT2zvGcYImo4Hbh0xrs/eCZuGK1EtR10/fxc43
	 lWFE+B5wY2w4H94YlNhup4iuBZ13EcgIKraMreh8Wq+xyGnADjd4xn1IXPRMvNEGwbY7e
	 Q6gA5mIlejRq+tnMCkor5xYGKUNabZ6ILa/lXW4O/G+X98pV4Z4GED/2v895RjcG7PRiG
	 eJCftXADALiSe5EcIoPYGkso7zkw5ZCvpJyNGnaPz2z8ndWkIgnM7+I/v6lNZcsQ/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796853678;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Q/9+XWsuC+pZAjLO2kLIyGVtVNBVNm7yNufYi/196Oc=;
	b=Nw8KQ5YR97gJZFylEnQpDKUllf3uqNZLZOI/2VciZ5aNgQGdgkremA3/WpkByQ9+6760
	 ROz+V0kNCIOPlXnZORyr61lRzg6e1EFtLKMOpBuIxDtXx5aWXLunHayKMF1dZ9KAnQW+u
	 piOq7lloulYoBE55UEMVo3yFAOacTAStdb7mYy3C1HK65LyQRen3h9PYlwuIpHKoQJ8bG
	 6ukTdpIaYdp1gJoZx+mbUku07yAdGubKIQkalua75Y3wr0hhSWN3NkCLGzbSoajitmWzC
	 9Cq9wQc9H13oTcnejdZUTIHNA4NA66f2j1LhNZEPcZqGy4B8IMoAVelo2cQoXpyEBCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EBAtTXp0;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5339606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5339606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EBAtTXp0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796853678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q/9+XWsuC+pZAjLO2kLIyGVtVNBVNm7yNufYi/196Oc=;
	b=EBAtTXp0/V0My2vC0b8W2xAdox3eZ8Ffbxq8xzMjX7Y65MH0Nz6w7RwnTL3gxpP8EZw2Nj
	awBUIY7mIq3fy2EsiYLzD2Y/0uZ5botJQdGaJmSan6GPTwyG34/rQoK9OyvPsDn9mVmQyv
	g6NPKCUQ2hiHpjkBjCeacX1QO/HGi6c=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-59-_Mkl6aINN1K9Y9_vvrWR5w-1; Wed,
 9 Dec 2026 22:01:13 +0000
X-MC-Unique: _Mkl6aINN1K9Y9_vvrWR5w-1
X-Mimecast-MFC-AGG-ID: _Mkl6aINN1K9Y9_vvrWR5w_1796853672
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F3B05185FE73;
	Wed,  9 Dec 2026 22:01:11 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 390B41803A92;
	Wed,  9 Dec 2026 22:01:10 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: sashiko-reviews@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [RFC PATCH bpf-next 2/2] selftests/bpf: Test reading user floating-point registers
Date: Wed,  9 Dec 2026 14:01:10 -0800
Message-ID: <20261209220110.2510323-1-deparker@redhat.com>
In-Reply-To: <sashiko-outbox-259384@kernel.org>
References: <sashiko-outbox-259384@kernel.org>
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

> Does uprobe_user_fpregs__attach() fail the whole test when kprobe.multi
> is unsupported?

It does, but the BPF selftests config requires CONFIG_FPROBE=y, and
other tests attach kprobe.multi programs alongside others the same way
(missed_kprobe_recursion, for example). I'd rather keep the test simple
than handle kernels built without the required config.

Derek

