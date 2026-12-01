Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110263;
	b=3wh1WfYSJPKXFH7Vdr9y2EWcx9ZG0o4CSaLf6kFrVkmn7bC3FEEFG/diDg4HeTKeOeCf
	 n55eYt4MF6tz0OJ55KHv+fU3w91r72CFo6/UPUEuZk4Iq0vyqHX7wrpq+qRgiL4VtK/+Q
	 ucKfvOq4oypAPxwMnkJXWJYzBuD+gs+rQc4hltvfia5Jwe7aVtmi/LFl6bKz6O5LtOQZw
	 Sd1fbzeTcZTbjGQWjNm0KoVubcTr+6qePOtsW3s4SL6+EbLnhYU3ATboOn3kE9o7F/Kgc
	 vUagonvGuarzljTU1cC/IDw6Nl88IFpW4b5EN+vo+lz+bspx+hT+mhKWtMw3plpOtHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110263;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Fc96u5Gpgqn1E6PD7AI+bdXAFEeFrkRF6pYfaIQzTtg=;
	b=0JHt4dsR/o7B4brmwPpHoFHfjG9Csu6cVvT7dOeTfxNyvDQcLvnOaQaCohGY+1ZWP3gb
	 H+5jY2VEP3HIu/tenG7EWTlaQl0lXhXjK5VwZ2SJGxDeRzdfxLtvLTTSifD0U3RWcBpeW
	 /gcjhfWPQFDtyd3KBw5ILB0pYpcnXwjuGHUsRS3zy+S3AyvUtb+2/ngDtOQoOA7W8UgKy
	 ACLLYMQOMGF462Xex/exM+gwIr2S5zcGmEIDLTZjt6CEX6xTC3/yPy7MOIvtz+eHAoVAt
	 aaB6ZzkyYbSHhS48UZWxji50GFMhme9Ph+8uV7rmpcCQ41l8aas4ssjghta71JDV1DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3907606A33F;
	Tue,  1 Dec 2026 07:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3907606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 222bb068ed5911f19a56ed5b684f684d-20261201
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:fcf645ab-277b-45da-b843-0ffca0ce5560,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:76253a9d82013607f747d0e499ca28e2,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|865|898,TC:nil,Content:0|15|50|99,
	EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OS
	A:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 222bb068ed5911f19a56ed5b684f684d-20261201
X-User: weirongguang@kylinos.cn
Received: from [10.42.124.137] [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <weirongguang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_128_GCM_SHA256 128/128)
	with ESMTP id 1002863031; Tue, 01 Dec 2026 15:30:50 +0800
Message-ID: <59bbb352-6179-47b5-b99a-aa156ff6f883@kylinos.cn>
Date: Tue, 1 Dec 2026 15:30:47 +0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v12 0/2] tun: fix re-attaching the socket filter
To: willemb@google.com, Rongguang Wei <clementwei90@163.com>,
 netdev@vger.kernel.org, bpf@vger.kernel.org
Cc: willemdebruijn.kernel@gmail.com, jasowangio@gmail.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org, ast@kernel.org,
 alexei.starovoitov@gmail.com, andrii@kernel.org
References: <20261123054209.89946-1-clementwei90@163.com>
 <willemb.2f9ab07256d02@google.com>
Content-Language: en-US
From: weirongguang <weirongguang@kylinos.cn>
In-Reply-To: <willemb.2f9ab07256d02@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



willemb@google.com wrote:
> Rongguang Wei wrote:
>> From: Rongguang Wei <weirongguang@kylinos.cn>
> 
>> This series fixes attaching a queue to a TAP device, which re-installs the
>> socket filter of a persistent device.
> 
>> TUNATTACHFILTER keeps only the sock_fprog header, so the instructions are
>> read from user space again for every queue that is attached later. Keep
>> the program on the device instead, run it from tun_net_xmit(), and record
>> IFF_NOFILTER per queue. Patch 1 does that. Also removes the exports of
>> sk_attach_filter() and sk_detach_filter() because no caller in a module.
> 
>> Patch 2 adds selftests for the re-attach, for bad programs with and without
>> queues, and for the IFF_NOFILTER paths.
> 
>> Thanks to Willem de Bruijn and Alexei Starovoitov for the reviews.
> 
>> ---
>> v12:
>>    - drop the EXPORT_SYMBOL_GPL() of sk_attach_filter() and
>>      sk_detach_filter(), as Alexei asked.  It is a cleanup on its own, so it
>>      goes in a separate patch and the stable backport of the fix does not
>>      carry it
> 
>     The v12 changelog is stale (as Alexei noted on-list) and contradicts
>     the actual series: the EXPORT_SYMBOL_GPL() removals in net/core/filter.c were
>     folded directly into Patch 1/2, which carries Fixes: 54f968d6efdb. Dropping
>     exported core networking symbols is a net-next cleanup and should not be
>     carried by a Fixes-tagged net patch destined for stable backports; please
>     drop the net/core/filter.c hunk from this net series and send it separately
>     to net-next once the fix lands.
Sorry for the stale changelog: that text described the plan, not what the series ended up containing.

v13 will drop the net/core/filter.c hunk, so the series is tun.c plus the
selftests only. The export removal will follow as a separate net-next
patch once the fix is in, which is also what Alexei asked for originally.
