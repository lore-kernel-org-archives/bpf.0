Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815213;
	b=0pHO/HFJ5wbHspvmtuLw0wRqMrIr2lfkjfpvZr94sfnwxpm0ieUnTXIx5zULgVMIpbzH
	 y6RzwSmCYguMLo0fsUdS82g8O3ky3YLNWIFOAlfsC37ebD4SSOUFhc0ZuUEoCQK6Hr6kV
	 sfNcKshVFmQIZtkPVQ3WxEZ1inE/xuX99pSmytCqxn/+wnpJwU63APFu3ZFcekcpGrRm+
	 YLarPEyZtNqNd4YeaxhjSP2rlrCcQ+C9Roj0QfgD1EJALDZ8jV5BZytWgJqrRvSYRBKCn
	 dKRlnN59+QqEu62eEZ/DOUpgGT6Gf1GfD3pEzvIln4QmJo+JXmMpDXUb4IpeAu8bL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815213;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
	b=jwEtamj8yblFe9b8LYNCCYUZkqWr/e/z7Csxw1CixbS7YifaZv8xtR8iEDvW6EVaAH++
	 /wsGj1Omi2Xr1jbLeTYSEWEqjsf5ZM6kle+938AZU1wThICiMQJEgNg0YI6fgz6cHy7i+
	 /EZNkiAUITmuHbo8QXDqTEuzJGHfr0mmYBpyy+/SbtRbQbdCURHSTF5A6FCl1qanGIHGf
	 nfkGVjW7uXjuSsJ0tLCsYp6nLP0U28MFpgjhMs1ZZOwe71Pl3ul/gQAkGFcboLh8L7NDg
	 HnzQxbXpJc2JSMd3024RmoN3ml5+NGyYkOsXdoezcSKsHe2EjVWuNaZt3LDkHReej0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ng8q0JIv;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C0A606A336
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C0A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ng8q0JIv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815213;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cERSGZwZJGM1Sh0RTWP6gm2dJsfyEFP8NWQZnRioxnQ=;
	b=Ng8q0JIvvWYz45T1/tEZAZFKAUYZ5Bwebxap8V6UbJr9vLrfd2sAITEmzS4unfifbMvhEd
	m/iY0Q2pGQDGRznWAZMjxM0tGx2Cao7yqVtjKK2K+d4x+PY2Fa1xMrt3dJ/NDYw0AC9m/A
	RfafbSwBxiQ0nFcX2pL1JEONcAiJrq8=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-589-UxUKal15MCW-UrqwBXZKyg-1; Wed,
 9 Dec 2026 11:20:10 +0000
X-MC-Unique: UxUKal15MCW-UrqwBXZKyg-1
X-Mimecast-MFC-AGG-ID: UxUKal15MCW-UrqwBXZKyg_1796815209
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2737819D2598;
	Wed,  9 Dec 2026 11:20:09 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D9F84195605E;
	Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 10/10] ice: fix unsigned stat widths
Date: Wed,  9 Dec 2026 12:19:57 +0100
Message-ID: <20261209111958.1145471-5-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256175@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-11-poros@redhat.com> <sashiko-outbox-256175@kernel.org>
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

On Tue, 08 Dec 2026 10:22:03 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Can widening tx_restart, tx_busy, rx_buf_failed, and rx_page_failed to plain
> u64 introduce 64-bit load/store tearing on 32-bit architectures?

tx_linearize next to them and all the eth_stats counters are plain u64
and are read through the same ICE_VSI_STAT() table. The four fields now
behave like the rest of the VSI stats.

