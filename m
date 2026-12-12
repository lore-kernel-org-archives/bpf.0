Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084586;
	b=POa7MedKX5r42E1eX7l9QlDSSjeHilrDGxXTbHENagmt468jQm2TIxLG34/XFPjbWcMa
	 NswtHzvCI0ipOfuBm2p/YZbNlU4y+98yw2ozF/2k6VBWcqR5gvKxWKKSQc3rHOIoE6xos
	 ki6GdLMDZm/a2ufYVjaRqgLsNNpjkBezZgaP8iyR2Bu+UvgmZRtB7XAUFxtnC4K9iWL4W
	 MoVRaNZVbLqAhT/ltJ/TPTIyrWnkl4n53fPV0yn7WFFrGXU3WFSSnU8h2omNPdLvubTXM
	 rpUDtH6uAG1Gf10qZV3Z4W+Dj0inJAw7VLow5cFEmakbaIbpVGuN+Wjd2UCrBXjXAjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084586;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CP00CMuUcf33zxOV9qK3PZQ71se+VjjIXQ4aB0dEesY=;
	b=W75antKqJKIVeGxIdAIAelWN34HtAoeVD4mAAu6MkPRvcGNLf4ROVzv+WL+VHrsZ3SbQ
	 N218VKiPTkfrMT+MfL8xCJOz2rq2FhgRUfiKmZMXU2/jeGrll3LbrfDfKyaRRZq9qkdEv
	 sAQ7p483V6ISJth4IEZAm4T7HWLiQCyLn0IYIytG2IIqbig+w3j/LOJErbsLg5c0tB3km
	 JBc0EHgkUc855g9wR8w8T3ptKHAyu2Ph2+20PskQ/QYFZvdDWFEm9YTA0FyhTsInhHyKB
	 Qigq8fGe1pR74hLr82xCKEYKZtebbjTc/GT43SOlpdFtBqUqWTiU4gv7ZKaMxdvWMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="xKaTi/cu";
	arc=none smtp.remote-ip=95.215.58.195
Received: from mta1.migadu.com (out-195.mta1.migadu.com [95.215.58.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62AC6606A31D
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 14:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62AC6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xKaTi/cu
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=MgoXU9rBVLxZqGNsyEvfpQSYRamwCUWv/bASwFWR15Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797084582; v=1; x=1797689382;
 b=xKaTi/cueQXSKnR0EOnTEb2vnAXJT4fi+Tu+mRmOyx3se0AyqEczp0qCawCOvPMgG1s6mGNc
 XqmCTOFTxBuVY0S0mUeyz3grZ4CryTCUKvXa6kUJDP3of+2h0zwFksvx0H5AVOEquYF0mjgr9dM
 1RDVoluewD59UC6cFFAyRyIU=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 05c1d642e55fc484;
	Sat, 12 Dec 2026 14:09:42 +0000
X-Mizu-Trace-ID: 05c1d642e55fc484
X-Migadu-Flow: FLOW_OUT
Message-ID: <9e868153-3313-4117-914a-02cf0a7cb102@linux.dev>
Date: Sat, 12 Dec 2026 22:09:24 +0800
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
Subject: Re: [PATCH net-next] netkit: Add software tx timestamping
To: Nikolay Aleksandrov <razor@blackwall.org>, netdev@vger.kernel.org,
 willemb@google.com
Cc: Daniel Borkmann <daniel@iogearbox.net>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 bpf@vger.kernel.org
References: <20261212085133.146378-1-jiayuan.chen@linux.dev>
 <b4bff8f3-143d-428c-9265-0acd6b6b8895@blackwall.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <b4bff8f3-143d-428c-9265-0acd6b6b8895@blackwall.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/12/26 6:15 PM, Nikolay Aleksandrov wrote:
> On 12/12/2026 10:51, Jiayuan Chen wrote:
>> veth calls skb_tx_timestamp() in its xmit, netkit does not. A socket in
>> a netkit pod that asks for SOF_TIMESTAMPING_TX_SOFTWARE gets no
>> SCM_TSTAMP_SND for traffic that stays on the node, e.g. pod to pod, as
>> no other driver xmit is on that path. Same for the SND callback of BPF
>> tx timestamping. Traffic redirected to a NIC still gets one from the
>> NIC driver, since skb->sk survives the redirect.
>>
>> Do the same as veth: call skb_tx_timestamp() in netkit_xmit() before
>> the BPF program runs, and report the capability via ethtool. Traffic
>> redirected to a NIC now gets two reports, one per device, same as veth
>> with a tc redirect.
>>
>> Doing it only for NETKIT_PASS was considered too, to get one report per
>> packet, but a redirect with BPF_F_INGRESS would still get none then.
>>
>> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
>> ---
>>   drivers/net/netkit.c | 2 ++
>>   1 file changed, 2 insertions(+)
>>
>> diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
>> index 82e608e733d9..f076ab63c82c 100644
>> --- a/drivers/net/netkit.c
>> +++ b/drivers/net/netkit.c
>> @@ -106,6 +106,7 @@ static netdev_tx_t netkit_xmit(struct sk_buff *skb, struct net_device *dev)
>>                !pskb_may_pull(skb, ETH_HLEN) ||
>>                skb_orphan_frags(skb, GFP_ATOMIC)))
>>           goto drop;
>> +    skb_tx_timestamp(skb);
>>       netkit_prep_forward(skb, !net_eq(dev_net(dev), dev_net(peer)),
>>                   nk->scrub);
>>       eth_skb_pkt_type(skb, peer);
>> @@ -353,6 +354,7 @@ static void netkit_get_drvinfo(struct net_device *dev,
>>     static const struct ethtool_ops netkit_ethtool_ops = {
>>       .get_drvinfo        = netkit_get_drvinfo,
>> +    .get_ts_info        = ethtool_op_get_ts_info,
>>   };
>>     static int netkit_queue_create(struct net_device *dev,
> 

Hi Nikolay,

Thanks you for your comment.


> Do you have a concrete workload in mind with this or actual need for it?

The need is BPF tx timestamping (SK_BPF_CB_TX_TIMESTAMPING), not apps
calling setsockopt() themselves. It is turned on from the host to debug
tx latency of a pod's socket, no change to the app. Its SND callback is
called from skb_tx_timestamp(), so for pod to pod traffic over netkit we
get SCHED and ACK but never SND. With veth we get all three.


> Note that skb_tx_timestamp() is not free, especially if CONFIG_NETWORK_PHY_TIMESTAMPING=y.
> But let's first establish for what purpose do you need it and also why measuring via ebpf
> wouldn't work for it.

A fentry/kprobe on netkit_xmit() only sees the skb. The timestamping callbacks
come with the socket and the tskey, so SCHED/SND/ACK of the same
sendmsg() can be matched by (cookie, tskey). Doing that from the skb
means going back from the TCP seq and dealing with GSO and retransmits.
A fentry also runs for every packet of every netkit device, while the
timestamp is only taken for skbs that were flagged. And the same sockops
prog already works on veth and NICs, netkit is the only one that would
need its own hook.

Regarding the cost:
With timestamping off there should be no difference: netkit has no
hwprov and no phydev, so skb_clone_tx_timestamp() returns right away,
then one test of tx_flags. netkit_xmit() grows by 10 instructions.

I measured it anyway, CONFIG_NETWORK_PHY_TIMESTAMPING=y, pod to pod over
netkit with a BPF redirect, TCP_RR 1 byte, 16 runs of 5s each,
mean +- stddev in trans/s:

unpatched            17383 +- 601
patched, tstamp off  17272 +- 566
patched, tstamp on   15252 +- 609

Off is within noise. On is SO_TIMESTAMPING tx software with the two
reports per packet read from the error queue.


