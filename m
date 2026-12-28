Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443335;
	b=POCWRDvoIwCAgPFpXq3WyK7n1AL9ksIdkWanRmfTbx9Oceuj3/7rwAv9CyNCZM/hdgMK
	 oDH7sYEBQ/07pGqvsQ9gm8nxJHRLXfZAQexyffAP+JrCMW/1AT9MA7cuo3buyhC9hrPbh
	 BOOphxOP3gXSItwrLXKDey3gqY4MevdVXGHQV1+oc+zqeXfWIMPbJm5mjp1VBH8BiQbOM
	 FdB0EF/AG0svn8GVpAGYB/HK1GdBpSu0exrfHZ3IlkMWNXKYO7/gDoIUPOKqa+bPHfnE5
	 fehrixh355adRc7lfBGf9C6oBEoibNXu2qTspREmxcDNB/0btsx0YYauDmywiX2eEAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443335;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OSx58XWbXjX9Ug9quDf43I2Xwm9oRiymcNzGrR1a2f8=;
	b=1SWU0Eo53EySpW3SZl3aBS+iS/ksN0DL6DGVJeN4FarNqSv1yxDax8gDQ3EuyifpRUxc
	 HGamjMZ0pmduAaGw6u8lFbktIzjm6WLrIBRuem8kFbBiyTR/HRvBA0KtyUHEuJFt6xIJF
	 CdOp4OTY5VLLYLp4UbVm6U4GA27cfHM1b/KqVAbYWsLPVn9vNheQjeVjQ0dOX3/ArkMkK
	 rrBnkGvFZPBOPrltwyrLgY3n4XOdsaboauStxnt8bt0QPsLLedhxtJTB6XSp85PqUi08B
	 vOKeM87lGf5iTJRVpPHm+TzNT/hxZUvHjq1Nzi0mXorbB0WX4vJiMcTIbbdwWGK3eTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IFsTrGe7;
	arc=none smtp.remote-ip=91.218.175.56
Received: from out-56.mta0.migadu.com (out-56.mta0.migadu.com [91.218.175.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23198606A684
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 07:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23198606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IFsTrGe7
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=J0WzJz08mQOTZnvya3Gb0bw2FzqBHIm4fJTPNCFbwVI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798443333; v=1; x=1799048133;
 b=IFsTrGe71doJHngZ5KAirO8pFCibcsTRRlx3h8W2ISGZ/oyfkBwjZLm8wh3QVNoCf9CO92eT
 7rRiiwDJPUh/mHjapLhiFxN1rnoHq/pIMwzs4GpN+kNCxaze8DqS2RsrJuPUfAwL2Ny7zoCTCqd
 EY/vaFey78vmu+K9BHs6357g=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 67517ccbccd53ed5;
	Mon, 28 Dec 2026 07:35:30 +0000
X-Mizu-Trace-ID: 67517ccbccd53ed5
X-Migadu-Flow: FLOW_OUT
Message-ID: <1b71f010-b33c-402a-8e0c-e0518ce52b5a@linux.dev>
Date: Mon, 28 Dec 2026 15:35:25 +0800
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
Subject: Re: [PATCH net] tcp: fix race with a child's owner in
 inet_csk_listen_stop()
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, lorenzo@google.com,
 aditi.ghag@isovalent.com, martin.lau@kernel.org, bpf@vger.kernel.org
References: <20261220002537.114902-1-jiayuan.chen@linux.dev>
 <20261226225117.1256451-2-kuba@kernel.org>
From: Jiayuan Chen <jiayuan.chen@linux.dev>
In-Reply-To: <20261226225117.1256451-2-kuba@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/27/26 6:51 AM, Jakub Kicinski wrote:
> This is an AI-generated review of your patch. The human sending this
> email has considered the AI review valid, or at least plausible.
> ---
> tcp: fix race with a child's owner in inet_csk_listen_stop()
> 
> This patch makes inet_csk_listen_stop() take each child's socket lock with
> lock_sock_nested() before bh_lock_sock(). It now waits for an existing
> owner instead of destroying the child underneath it. BPF context can't
> sleep, so tcp_abort() skips inet_csk_listen_stop() when
> has_current_bpf_ctx() is true. In that case bpf_iter_tcp_seq_show() calls
> it once the iterator prog has returned.
> 
>> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
>> index 1404f2132e84c..395fdad0a6216 100644
>> --- a/net/ipv4/inet_connection_sock.c
>> +++ b/net/ipv4/inet_connection_sock.c
> 
> [ ... ]
> 
>> @@ -1537,10 +1543,11 @@ void inet_csk_listen_stop(struct sock *sk)
>>  		struct sock *child = req->sk, *nsk;
>>  		struct request_sock *nreq;
>>  
>> +		sock_hold(child);
>> +		/* The child is in ehash and can have an owner, wait for it */
>> +		lock_sock_nested(child, INET_CSK_CHILD_DEPTH_NESTING);
>>  		local_bh_disable();
>>  		bh_lock_sock(child);
>> -		WARN_ON(sock_owned_by_user(child));
>> -		sock_hold(child);
>>  
>>  		nsk = reuseport_migrate_sock(sk, child, NULL);
>>  		if (nsk) {
>> @@ -1574,6 +1581,7 @@ void inet_csk_listen_stop(struct sock *sk)
>>  		reqsk_put(req);
>>  		bh_unlock_sock(child);
>>  		local_bh_enable();
>> +		release_sock(child);
>>  		sock_put(child);
>>  
>>  		if (!has_current_bpf_ctx())
>> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
>> index f4a0afa862ba9..4375d2d680c9e 100644
>> --- a/net/ipv4/tcp.c
>> +++ b/net/ipv4/tcp.c
>> @@ -5174,7 +5174,9 @@ int tcp_abort(struct sock *sk, int err)
>>  
>>  	if (sk->sk_state == TCP_LISTEN) {
>>  		tcp_set_state(sk, TCP_CLOSE);
>> -		inet_csk_listen_stop(sk);
>> +		/* bpf_iter_tcp_seq_show() does it after the prog */
>> +		if (!has_current_bpf_ctx())
>> +			inet_csk_listen_stop(sk);
>>  		listener = true;
>>  	}
>>  
> 
> [Severity: Low]
> With this guard in place, and with bpf_iter_tcp_seq_show() calling
> inet_csk_listen_stop() only after the prog has returned, does any caller
> still reach inet_csk_listen_stop() with a BPF run ctx set?
> 
> The remaining callers are inet_csk_listen_start(), __tcp_close(),
> tcp_disconnect(), tcp_abort() (non-BPF only), bpf_iter_tcp_seq_show()
> (after bpf_iter_run_prog() has reset the run ctx), mptcp_check_listen_stop()
> and mptcp_listen(). None of them appear to run with a BPF run ctx set.
> 
> If so, this check at the end of the loop in inet_csk_listen_stop() is now
> always true:
> 
> net/ipv4/inet_connection_sock.c:inet_csk_listen_stop() {
>     ...
> 		if (!has_current_bpf_ctx())
> 			cond_resched();
>     ...
> }
> 
> It also suggests that BPF context is still supported, while the same loop
> now calls the sleeping lock_sock_nested() on every child. Should this
> guard be dropped?


Yes, it is dead now. I'll drop it in v2.

> 
> Two comments further down in tcp_abort() also look stale now that
> inet_csk_listen_stop() takes the child's owner lock:
> 
> net/ipv4/tcp.c:tcp_abort() {
>     ...
> 	/* Don't race with BH socket closes such as inet_csk_listen_stop. */
> 	local_bh_disable();
> 	bh_lock_sock(sk);
> 
> 	/* An unaccepted child might have been closed by
> 	 * inet_csk_listen_stop() while we were not holding its BH lock.
> 	 */
> 	if (!listener && sk->sk_state == TCP_CLOSE) {
> 		ret = -ENOENT;
> 		goto out;
> 	}
>     ...
> }
> 
> The re-check came from commit dbd62ad55a4c ("tcp: avoid double destroy in
> tcp_abort() of an unaccepted child"). It covers inet_csk_listen_stop()
> closing the child while holding only the child's BH lock.
> 
> With lock_sock_nested(child) added, inet_csk_listen_stop() now waits for
> the owner. That owner is tcp_abort()'s own lock_sock(), or the lock_sock()
> in bpf_iter_tcp_seq_show() in the BPF case.
> 
> If inet_csk_listen_stop() gets the lock first, tcp_abort() already sees
> TCP_CLOSE at the earlier "Avoid closing the same socket twice" check and
> returns -ENOENT.
> 
> Can the window described by that comment still be hit? The commit message
> mentions dbd62ad55a4c as the alternative approach. It doesn't say whether
> this re-check is kept on purpose as a defence.
> 
> Should these comments and the re-check be updated or removed?

Right, the re-check can't be hit any more.


