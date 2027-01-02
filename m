Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798908327;
	b=qkrMEJNUKhc+bVzVOrsRWYe4194fXK0uxrDgSi39SO0jV+F72WeoXHNWwHLSrWrgZ+oP
	 bCA4JGHf3UWGJghB9Hr4dHJQmP7ErZI8gyUYC9XoQ7t4BlnI4c8kG0kJgPEQ2TEsTUCuE
	 6Cogb9CN/sX0qI8CN4mtCoauyCtKE+rfETElyl4uWrhIFlCR/pEtbuOcHxkEsz0DNJPxG
	 Q7d5KXXBPq8DACBPk2TuR09Sy1jZNbLjZ4exQ4Yuv7AFvPmaygouLTNuToaBnxkNpHhH8
	 8BlQKdwHMXqA8hUKr/B5hchhmXpdYTrPb1DNVV3E+lH2QugbsycUFbxQ25fC9ME+FEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798908327;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=m0vzxld6W5OpnRlMbss6ONRZopTi99GDhgO5RF6QxSM=;
	b=LcWXf5rI3TR2M4evYby+AxSMR78GlGoitaLj/I+AtuBl8Jni4IBJPK1/7Qhn8mCSCHQj
	 We5P8s7nTmr0J5MnzXwqBlAp2UPhTkujj+RJsG+T4qdvN48HeoGRxloGXBvSsPsA4o4PO
	 KxX5uz6L0oa3q5JOZ1AFq0DFD2ZqZ74Ly/bZElcVufJfUcgHeEA7/+8TCHbF75MvFFjIr
	 7VwmTmzoJaTAQOzmg7uSz1gN4ybtaUCp+4bKrgLqE0LSwaxh1+Mccxgu1yqnkny2fThKA
	 eRZC0tdrR9CuIXZw1R+uKID6KmCsrKcUI8VfIhVL88gXZwMzC7tuIfmD29U/bT6bwDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=fCCnuCKM;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B333606A31F;
	Sat,  2 Jan 2027 16:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B333606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=fCCnuCKM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=m0vzxld6W5OpnRlMbss6ONRZopTi99GDhgO5RF6QxSM=; b=fCCnuCKMzZ7i6cXonfZT0BoT8f
	OiC1Ld9U7IqPZqpmLs5u2P0b7yM0rYPmOiZ0vBB45Z/Agr66sZVz3V1rOY4bA66WEezgjiOOa6TcX
	3jmZmN41IcJvk/qTUwR4m3/ir76+jju321ApIgNYmzn4fAzZPVllWOGTEYkudw4HFbFs=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xk2E7-0080Cv-5g; Sat, 02 Jan 2027 17:45:07 +0100
Date: Sat, 2 Jan 2027 17:45:07 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: James Sawyer <jamessawyer@outlook.com>
Cc: Sabrina Dubroca <sd@queasysnail.net>, Minjun Choi <sbfmt06@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Hannes Frederic Sowa <hannes@stressinduktion.org>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"bpf@vger.kernel.org" <bpf@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH net] macsec: drop transmit frames shorter than an
 Ethernet header
Message-ID: <06920911-dfb9-45a0-8ac3-e3d5dc1f2a80@lunn.ch>
References: <20270101-macsec-short-tx-v1-1-9f97a4b40706@jamessawyer.co.uk>
 <3a2426e8-e593-40c3-aa92-58c53e9cf6e7@lunn.ch>
 <DU4P194MB2971E0D6FFBB7CB78F8EB942A72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DU4P194MB2971E0D6FFBB7CB78F8EB942A72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>

> User space did. In copy mode the frame enters the kernel in
> xsk_build_skb(), and its length comes from the Tx descriptor. The
> descriptor checks in net/xdp/xsk_queue.h refuse a length of 0 and nothing
> else that is too short, so an 11-byte frame is sent to the device as it
> is. I did not see AF_XDP mentioned in the other thread.
> 
> Packet sockets have the same kind of entry point and do check it:
> dev_validate_header() refuses a frame shorter than dev->min_header_len.
> 
> Would the same check in the AF_XDP copy path be right?

Probably. It is a good starting point, and then let the XDP
Maintainers comment on it.

	    Andrew
