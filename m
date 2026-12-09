Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815208;
	b=K1AQc21cFfTpG1A+wbCFODiLF7oUXYejTDM3CN6CrqNwcZplS+9UcS2zrHtcOHy+ScdB
	 Wcg4kjxbHwMfEmqHqNJHtEKGcACAbkcDi7Hn7FZDwbQngR6fYgfWda3nK6n3ASQpdzgPR
	 utuCR/KTtGsJFS5K005PJm/IXs6ybEnFXmOqV/q3z3qu+V5GR6iA8F2sblv/pY5MsPbwP
	 MN9bEUjmP+0+WcZi7iCgF29SEYpT0XKvd/6jEgIjGpzyYj/Nk70KI6pV1srYUepyh3wup
	 WcHqzahspFXFAqgyLWtD5Eezwup5JF9CRO2dD8B55ap4Bb9d/0CLh1WFK1HQ+hblr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815208;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=w3UV+A/3PrDGpcc58/3dpfjupyaExjANyw5Pm3o2MuI=;
	b=1g/ugcnrNMPPles2/qi+hF1LniMoBnhnOwx9L4j2vQfHsZBtZ+TdpDuHIqlwYHsZzMEq
	 9iZwugkISf3EvXl8NTy1JQQhMxPAPyyCPYDtJIuxo+qA0xLGwJOspA7RFrvdVTY8a5UJD
	 YDnOC2pZMM4/ShQqgZaeVuzmXqzKKCLDZMgFF8evGR98PzNhMzxh8EYhm685My8LHpECT
	 LjtFDTObHZ34nNeVQdI7mvAEmcfHOcEwFfJoPX9pwB4Gx/jWJ7OGpBdH1S0UjVM12YyrA
	 wB4jsgSNm+LFnnTvvitI+dHl0ValKaPmR02kdsVpkunyPQ390twWtv4MdLZbhnNt3MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fz13aUNr;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887C0606A33A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 887C0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fz13aUNr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815207;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=w3UV+A/3PrDGpcc58/3dpfjupyaExjANyw5Pm3o2MuI=;
	b=fz13aUNrVaQZx/lCFqRz1yknsuDMWOmDIzUqTQcYhLjYe9saUbdEvkMov/uDCn/d5h296u
	TfWRPcT+/5jBkqY1nSjQoQz6YgHDEk6pfR6owxMAbhOSwuJS6E1bj9xagTNmDwS2sll1vc
	iEBmUUgaPJibL5oHfqrYndwR1QMM2Ow=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-21-kfk4aslJMIm-zxDl0u4PsQ-1; Wed,
 9 Dec 2026 11:20:05 +0000
X-MC-Unique: kfk4aslJMIm-zxDl0u4PsQ-1
X-Mimecast-MFC-AGG-ID: kfk4aslJMIm-zxDl0u4PsQ_1796815204
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DFC8518015CC;
	Wed,  9 Dec 2026 11:20:03 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 92550195605E;
	Wed,  9 Dec 2026 11:20:02 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 04/10] ice: restore the default XPS map after a netdev TC change
Date: Wed,  9 Dec 2026 12:19:54 +0100
Message-ID: <20261209111958.1145471-2-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256169@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-5-poros@redhat.com> <sashiko-outbox-256169@kernel.org>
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

On Tue, 08 Dec 2026 10:22:02 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this race with ice_vsi_rebuild() freeing vsi->tx_rings?
>
> During a PF reset, ice_rebuild() calls ice_rebuild_channels() after
> ice_vsi_rebuild_by_type() has dropped vsi->xdp_state_lock and rtnl_lock.
> ice_rebuild_channels() then reaches ice_vsi_cfg_netdev_tc() without holding
> vsi->xdp_state_lock, rtnl_lock, pf->tc_mutex, or rcu_read_lock().

The race is not new. ice_rebuild_channels() runs from the service task
without RTNL or tc_mutex, and it already walks the Tx and Rx rings of
the main VSI in ice_chnl_cfg_res(). ice_vsi_cfg_netdev_tc() was called
from there before the patch as well, the patch only adds the loop. A
mqprio change during a PF reset with ADQ active races with all of that,
with or without the new read.

The ADQ rebuild has to be serialized against ndo_setup_tc. I will send
that separately.

