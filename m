Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598006;
	b=TMX90KJKvRf8wWiTrZETO9aegrPTL/Yp+2qAUokXmz9US715XTMF3VD1v4k+yHmYj+F6
	 WKlIV+tG0ErEH0op32rKYx5toFDE3FUE9/NSzYvefUFKk0IDvmxf3Mc76KRFkKJ5XZ1fS
	 1ua7EGB77gDuQZmddvH1d+UySXZme21sI2TMlFeOAJvf4ve8g9vhuyT81dpbbqwHBgSbf
	 X3/gkJDkEIuVGAaa5WdtQ3FfTHOixq/qknZIe0VKH1vRtRsWAsi98P14e314n2mM0S2lM
	 PXXhyKso/xPWnf7KrMQlYs9QBdWLlv/u9tZrq+817hbY9ozY2Rq3KLetLCtB0G5jY1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598006;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6IADRW7Psvo5B9GRO1F8uwYTrVIZDxK6eyHIZBUQ6+U=;
	b=qjrSXX7Xesv54/2EVkvtcf5lDesu3sI0jxG4oPIXTA911zd3YXVQ8VgY0HY9mPXfHXtU
	 UlFnuDsaaRP6MVMSANLHPhlDbjiBWduKumB9Hjlwb/C7BCnhE6Pd+mzQst/4Ttn4Ncp8w
	 WtZiLGfz1jnh498/y6py85agEohEF6Yv9mQMb4zgCyXghUDR2YkIDTnRXUhzUh9Knju6T
	 n8ktZ/MJwxMzCgAFxhk112OFhRcE466KuYuBnN8yJhtMkSlWrAnk6LQEFa74j6bg6zuWd
	 TnpNyAaT49HpX6/pqaUvV+htWQ+7SNsid70m3dfCEHpgKX9hUmi0UilBQB41SSrYxoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wc3WbBt1;
	arc=none smtp.remote-ip=95.215.58.54
Received: from mta1.migadu.com (out-54.mta1.migadu.com [95.215.58.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD4D606A6BC
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD4D606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Wc3WbBt1
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=S0Bk3W1eZ453vE8Adm+TuWe6Ere3/30LJcPLOufUvzI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797598003; v=1; x=1798202803;
 b=Wc3WbBt1OGGel+/+3CngA0CCreVUjpXA8+iUEIXFH0/afXARPPmpRTy8B7CHZ9ed9ARoE9JL
 DuYYXDPEeslNd0ZjFs2t5/YcZi4bPHYnSLBcMyk2YYGxbnio6WvMGDHwCY3ni67qwRVbFxINUhY
 zF2CFHeQBOtCm4/iVa8h396E=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6de2e28d50db179f;
	Fri, 18 Dec 2026 12:46:43 +0000
X-Mizu-Trace-ID: 6de2e28d50db179f
X-Migadu-Flow: FLOW_OUT
Message-ID: <11a27e08-4079-4ba2-83cf-c1c3c65c0b01@linux.dev>
Date: Fri, 18 Dec 2026 20:46:26 +0800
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
Subject: Re: [PATCH net-next v1] bpf: tcp: Support MPTCP listener fallback in
 bpf_sk_assign_tcp_reqsk()
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, kuniyu@google.com,
 matttbe@kernel.org, pabeni@redhat.com, martineau@kernel.org,
 geliang@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, willemb@google.com, horms@kernel.org, daniel@iogearbox.net,
 john.fastabend@gmail.com, sdf@fomichev.me, martin.lau@linux.dev,
 ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, ncardwell@google.com,
 bpf@vger.kernel.org
References: <20261217052255.182931-1-jiayuan.chen@linux.dev>
 <179757224991.3147.12855490869561495199@kernel.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <179757224991.3147.12855490869561495199@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 1:37 PM, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 1 · Medium: 0 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] bpf_sk_assign_tcp_reqsk() in net/core/filter.c checks only
>   `sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN`.



Same report as sashiko.

This is not introduced by this patch.

There are other known ways for a malicious BPF prog to crash the
kernel through bpf_sk_assign_tcp_reqsk/bpf_sk_assign, and they cannot be fully
prevented.  This one, which Matthieu also pointed out, is a separate
issue from this patch.

> 
> --
> 
> bpf: tcp: Support MPTCP listener fallback in bpf_sk_assign_tcp_reqsk()
> 
> This patch lets bpf_sk_assign_tcp_reqsk() accept MPTCP listeners, but not
> listeners created by the in-kernel PM, and it still allocates a plain TCP
> reqsk. For a BPF reqsk, cookie_tcp_reqsk_init() now leaves is_mptcp at 0,
> so the child falls back to TCP. The patch also removes the MPTCP listener
> drop in cookie_bpf_check().
> 
>> diff --git a/net/core/filter.c b/net/core/filter.c
>> index 0b53d44f6f26d..a12d51aba9f34 100644
>> --- a/net/core/filter.c
>> +++ b/net/core/filter.c
>> @@ -12710,8 +12710,11 @@ __bpf_kfunc int bpf_sk_assign_tcp_reqsk(struct __sk_buff *s, struct sock *sk,
>>  		return -EINVAL;
>>  	}
>>  
>> -	if (sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN ||
>> -	    sk_is_mptcp(sk))
>> +	if (sk->sk_type != SOCK_STREAM || sk->sk_state != TCP_LISTEN)
>> +		return -EINVAL;
>> +
>> +	/* PM listener is only for MP_JOIN */
>> +	if (sk_is_mptcp(sk) && mptcp_subflow_pm_listener(sk))
> 
> [Severity: High]
> 
> Can a SCHED_CLS program pass the listening msk here instead of the
> listener subflow?
> 
> The kfunc only checks sk_type and sk_state, and a listening mptcp_sock
> passes both. mptcp_listen() calls mptcp_set_state(sk, TCP_LISTEN), and
> the socket is SOCK_STREAM.
> 
> A tc program could get the msk like this:
> 
>   bpf_skc_lookup_tcp()            /* listener subflow, acquired ref */
>   bpf_skc_to_mptcp_sock()
>     bpf_mptcp_sock_from_subflow()
>       return mptcp_sk(mptcp_subflow_ctx(sk)->conn);
>   bpf_sk_assign_tcp_reqsk(skb, msk, ...)
> 
> bpf_skc_to_mptcp_sock() is listed in is_ptr_cast_function(), so its
> result inherits the reference and is treated as trusted. The non-strict
> btf_struct_ids_match() walks mptcp_sock -> inet_connection_sock ->
> inet_sock -> sock, so the verifier accepts the msk as a struct sock *.
> 
> For the msk, sk_is_mptcp() reads tcp_sk(msk)->is_mptcp. The mptcp_sock
> does not own that byte, and for a v4 msk it can lie past the end of the
> object.
> 
> Before this patch, a non-zero byte there only made the kfunc return
> -EINVAL. Now it leads into the new helper:
> 
> net/mptcp/subflow.c:mptcp_subflow_pm_listener() {
> 	return READ_ONCE(mptcp_subflow_ctx(ssk)->pm_listener);
> }
> 
> An msk never attaches a ULP, so inet_csk(msk)->icsk_ulp_data is NULL.
> Would this dereference a NULL pointer in tc ingress softirq context?
> 
> Would rejecting !sk_is_tcp(sk) before the sk_is_mptcp() check be enough
> to tell a subflow listener apart from an msk?
> 
>>  		return -EINVAL;
>>  
>>  	if (attrs->mss < min_mss)
> 
> [ ... ]
> 

