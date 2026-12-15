Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.39.18.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356507;
	b=rX+dlBtgwgUMFdDOhcyTOZQ3t/PES13XvS3h4ekWdylNOxq+5NABCQ4Et3MJVV0uL3/1
	 BVlhqaxkTHJm6yzwS7fquyQM4KdhQpvuETXODLsMCUVg9YMWDUisw9+D3wDNlYRg6O6o0
	 Lm7ANNbiezfsDPBDJcVrehfZolf9BHn0GZT75rgG5S2s4fIUT17O+k6yUnag1H65POgdD
	 gPyexaZei6jn/u1I/myDUpgf2EF/VRdc0lhzRErE3jRRJaJ9tMPHnUsEIVBYLMBzDgkV7
	 IWnUOQYHnXOMzgmUJswHwKLM8VKxTMjmBc6WHitrJL1Hf5mgJyNaJTS2NyGASbbm0gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356507;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:Date;
	bh=ZRO9InQRXLNUYJCDo7icYRNHwOutAmTIaw8+Aff/KNc=;
	b=GBR9t/DGfIZoJw5ffh4CQ/T2p4jB6SPC65oqu2PMiKh7RGm5/MgxxePL/vXxDc6YwZ8n
	 dKLZRh9dE0yI9583qNyyBtjpX+4qnIwOZtW6rBa1Zu5C+OKeytNVZrMU1WJVwDRvtM9ex
	 KJghrZC/w9D5RcDhqnzXeJHjEYdvsyN1kjARdt0AfsEz2sVO3w4NZVSNm2wm3aTWL8pLo
	 uB37WAw7P570DJO4vmar+JDJaujMQ/RIuCS4vYfnImwd1x6ONrvKlgSmZmppHV0SWduYN
	 ZqKarUixYB4zWC0Ayh2SJygwIxQXUt0hCjEtP2bWJJ+iU7637zcXzVhKZygMoboVbCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inode64.com;
	spf=pass smtp.mailfrom=inode64.com;
	dkim=pass header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256 header.s=kvm9 header.b=IMpxth6F;
	arc=none smtp.remote-ip=5.39.18.109
Received: from kvm9.srvdr.com (kvm9.srvdr.com [5.39.18.109])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82BB606A321;
	Tue, 15 Dec 2026 17:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B82BB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=inode64.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inode64.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inode64.com header.i=@inode64.com header.a=rsa-sha256 header.s=kvm9 header.b=IMpxth6F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=inode64.com
	; s=kvm9; h=Date:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Sender:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=ZRO9InQRXLNUYJCDo7icYRNHwOutAmTIaw8+Aff/KNc=; b=IMpxth6FMFMBaaFqfy5Pk8cKxg
	28HX9ZFKJPx5Af+4jToA4Y619TN/Flwm4l1xgQTKn7csIIfUopYIFmRgjjDhCGFJtA5busWL3yB4n
	4WfljIpLTR/7kfNJQdVo2S7ckOAKg+nSOFZ/HtlFmL2Gn+PySaLyV0z7Jn8CbktPyAw8=;
Received:  by kvm9.srvdr.com with local   (envelope-from <ffelix@inode64.com>)
	 id 1xdWWq-00000001ynV-3ku1 ;
	Tue, 15 Dec 2026 18:41:32 +0100
From: Francisco Javier Felix Belmonte <ffelix@inode64.com>
To: Frederick Lawler <fred@cloudflare.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, kernel-team@cloudflare.com, stable@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix page fault on XDP_PASS skb allocation failure
In-Reply-To: <E1xZQvY-00000000Jt6-3aZY@kvm9.srvdr.com>
References: <20261202-ice-xdp-fix-upstream-v1-1-31a1d5d26e87@cloudflare.com>
 <E1xZQvY-00000000Jt6-3aZY@kvm9.srvdr.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=fixed
Content-Transfer-Encoding: 8bit
Message-Id: <E1xdWWq-00000001ynV-3ku1@kvm9.srvdr.com>
Date: Tue, 15 Dec 2026 18:41:32 +0100

On Fri, 04 Dec 2026 11:54:08 +0100, Francisco Javier Felix Belmonte wrote:
> That host is not short of memory, so the failure path itself has not
> been hit there; the host that crashed gets the same kernel next. With
> the fix, that path bumps rx_alloc_fail in ethtool -S instead of
> oopsing, so we can report back if it ever goes up there.

A follow-up, now that the fix is queued for 6.18 and 7.3 stable: the
host that crashed on 4 Dec has been running it since 14 Dec, 21:49
CET. It runs 7.3.9 with the patch applied as posted, since 7.3.9 does
not include it yet. Same E810-XXV and firmware (4.20 0x8001b91f
1.3346.0), both ports up at 25G as Open vSwitch ports, no XDP program
attached.

After 21 hours:

- No oops, no panic, and no new ice or libeth warnings in dmesg.

- Memory pressure is back to what it was before the crash: swap is
  full again (20 GiB), there have been about 315k direct reclaim
  stalls since boot, and one order-0 allocation failed inside reclaim
  (swap_cluster_alloc_table, from a QEMU worker).

- rx_alloc_fail and rx_pg_alloc_fail are still 0 on both ports, after
  about 445M unicast frames and 3 TB received. So napi_build_skb() has
  not failed yet, and the fixed path itself has not run on this host.

The other host has been on 7.3.7 with the patch since 4 Dec. It has
now been up 11 days, with both counters also at 0.

I will report back if rx_alloc_fail goes up on either host.
