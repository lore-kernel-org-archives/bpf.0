Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841710;
	b=DuOdqbdpMdp1dNRG+muyRjWf0CcxZu5W97xONeCxXv22s229HvpRrRm+3DYj8Q+fkwdQ
	 IYM5kLPXUxbCZNm5wJWKI7HF/nabwd8sDvwXDJ6uCk9zIo+uuMNsZ09T+X4dMa+cUn72k
	 Y1v3YOecOxpsGoJI08jyT4SQEczQH6kznOBIEmiSyHO3jz8XmS5HVc6cvUpbQqEAsxcLR
	 A6eaM8867DzQK6ym6TNTc3GYFEc7hJnDEJMoBwSKsvAWBri/cZJ5HYyO/CgxGMlRxz5Lr
	 AJfKEVzc/8OJWUh6XV/kY1emVM6LF/ld73uqxP73qqitkmaNw7AWh8v/tnHahDfq+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841710;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+j1KI02i4P2LgYahQ0hA9a31LWoXR11idmWz1Te5dlM=;
	b=ZR6F4WW5gxNm49rcJ1MYvk/Olm7a2Y/2K0Z9Jil+d4xgkmZmRkq2WF7rNTnrKVrDMeJE
	 ojBCFXzzPrrlboyKltITIPtCvtRXVuegozyAvoq3f5AuIx3ZIA5xWhvc8q8cHRXB3899j
	 vI47I/sd7K6r6WieKhFlQBhIe3twt7KQPEeAUrBQePekymac5V3tHqFTOIVfnus997umA
	 3/80Bkwget0lJIyixdnThBASVtlkklOsUqmhpiUD+x+yp2Hla7e9wJuDMIk7ZPNLna/he
	 VmQy1xN3U03RoumwzzhxqOU0k9BVPwNS/0STZ05bLwdXLccxWh+ysuXPrIk6r+ybXqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hJgu89zF;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFB4606A323
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DFB4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hJgu89zF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796841709;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+j1KI02i4P2LgYahQ0hA9a31LWoXR11idmWz1Te5dlM=;
	b=hJgu89zFATF6aNjmmM+bdX12XeKAbCdy3qZA3ASwRXJn3f/aQGYDFKlFEN+pZqjGo8d3i3
	h6EdUf15n6IZ05t0l0Ag0mnludA5ALuj8TQdwTADC1wPsw09lyo3BICJqmSqFy/spfa9P/
	sT1ZHasOyCAXlcV9XNG6NMu3ZMwSErM=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-655-oTmt3kkgOaWTUeAnRbhNaw-1; Wed,
 9 Dec 2026 18:41:44 +0000
X-MC-Unique: oTmt3kkgOaWTUeAnRbhNaw-1
X-Mimecast-MFC-AGG-ID: oTmt3kkgOaWTUeAnRbhNaw_1796841702
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 43BCE1965632;
	Wed,  9 Dec 2026 18:41:41 +0000 (UTC)
Received: from deparker-thinkpadp1gen2.rmtusca.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id CB898BAD;
	Wed,  9 Dec 2026 18:41:36 +0000 (UTC)
From: Derek Parker <deparker@redhat.com>
To: bpf@vger.kernel.org
Cc: dave.hansen@intel.com,
	peterz@infradead.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	mhiramat@kernel.org,
	oleg@redhat.com,
	rostedt@goodmis.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [RFC PATCH bpf-next 0/5] bpf: Read user floating-point registers from uprobes
Date: Wed,  9 Dec 2026 10:41:35 -0800
Message-ID: <20261209184135.2495101-1-deparker@redhat.com>
In-Reply-To: <20261208213000.2441599-1-deparker@redhat.com>
References: <20261208213000.2441599-1-deparker@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Hey all,

Apologies again for sending this patch series through, it was a much
earlier draft that should not have been sent out and isn't
representative of what the final series was meant to look like. To
close out this thread, I have sent the final series I meant to ship:

  https://lore.kernel.org/bpf/20261209182601.2492487-1-deparker@redhat.com/

This series should be considered abandoned and superseded by the
linked series. Sorry again for the noise here.

Thanks,
Derek

