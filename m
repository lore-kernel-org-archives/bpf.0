Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796444391;
	b=IFodwolhxH/6FelOW/EEV/GmngUPmYLJH6r75Lodih9GBbF+YlY25jiGXoB3L5iqXUz9
	 kKlBengC1lJ9kFdd0IxE9fVfJs8z+o9muXZBYzC9VqIOCj4RANNURHdoSgUSjtNoDEDzW
	 XHEJfVmnh9MZ+SQX0EVFHzFpVastvlISJFLdnFNuqchIqSdH/btu45GyRb39+xikEqzvE
	 mNJWEgD0zPXmz5bgJeloMQbvRUKbqGv5bKxPWHhXLbxQwQS6HfxCRoORDZTkBxbneai6a
	 n4LGYFz/80BySWv8rrgESk8PXrZ0hz6+vUSBfks0uKRMOtFgQiUfRdHZSEQ88MA6grg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=gBhn/6euVK81T0Mf4AyE5o0zt904TSAgUHhSBsburaM=;
	b=4YYQNNfYCDbs3lvT3zgBj4cD4B7g1IFobxrHsrmHX7/N923/GxxmbdCLB2cvMpq+NpOY
	 5cQFu/tL2EFRlJepGqxpLWljTyjlBuXwT/6adPe5LU+fwJ0QPGeZwgtlgLn51oXpLshe/
	 cGvNzn5ClVM1mJxV6oh4HxfNhRozk7RGXsg8DS2ef3JOitMr2ltFYsgeoe86qhLNStnlp
	 8jg9FCp97dBQdqcJn99lM2eYgFf1zLeT5HDRbmxiYBiIkN3uXblIgsuxMBKrlUVJ5MQEA
	 ID0ZleikbOl0CkVrp/i03XeEwoqavDt5++umWVXOCLE4GuJ8D3tCzWKl6qZuUP+ExQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKnbgk9d;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0859F606A337
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 04:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0859F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TKnbgk9d
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1324372b3a.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 20:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796444390; x=1797049190; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gBhn/6euVK81T0Mf4AyE5o0zt904TSAgUHhSBsburaM=;
        b=TKnbgk9dJcvjuchG6SqEz8znvqQYB8NOHKj4ApPDpNWeSO3wZxfOqxD5Ggvj8WUWaD
         p65UjbCgtPGpeOPvvhddxHyAGtzS4/IPpAaLxjmzgpS+bqQ3wMblQQnH/DwXI1HzK7Br
         +51bIdOcYm8J45BnWR9NAuWvA/hhI0T+Rhg/kIdrRAJxTj1pYXGty498TFl+/F5ai8pT
         qmWI0yLniO7HdrKDQmg064PD2rZBFo66hhTQRq6MsRM6cTD9+GWQHBYL5EDEqX+BgNzS
         ljDpNdQcKXmGVdzfDc1IV2PHSXopZPrNuc7Beh6e1rYAre72h6PptyIn5g9dXTtELhSh
         6uFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796444390; x=1797049190;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gBhn/6euVK81T0Mf4AyE5o0zt904TSAgUHhSBsburaM=;
        b=uuumNN9MDBqFXa2+2HG+e4VRCFP1O/MPHuiK60NLr4tizm+xxYPLtnSWCaeXOE5i2x
         Fia9a9RqZco8NSivNJiLc6oA3fgx8K7uG8a8mz6pR5w//7D/8NSRdIlg6sl0OH3qzBH4
         GHi3TEiTUofBDdHNbuzFKfVSKxzN7nwkISq1V1AIzs1MmSkFxAbjQZectZYG9pyvZPyA
         w65vLg1KZTAFh9rnwhHWhvmcu2w7yq4NDQeTKh0r98pNsJqUXSOolofLUc0pLJvuANEV
         w+rh3iGTImBRHuVG9bFPSvHqTIW/ltKH9ZcrmMbLyb5p6KswWBOMf3EP8aUvsqKYsOpw
         ++Vw==
X-Forwarded-Encrypted: i=1; AL+hErFpLu6KVHISusDLAgwF40UTalLHCWZVcvj8IBnPTRAez/aACSXfKSG7IJBdYp+FBgv2AFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YZF4Sx84FgaUIHbQK3uqg7/Ta8s3YP9AC7GZ3IC6+sCY38yeE
	L2SZ63ZScMSb7yvzZETCh2tmwkPC3ekard3pC52lE4nYxuFi0xSrgFQQ
X-Gm-Gg: AZFdTZdRThFEMaRyP6Kdb7B+Wy4lLqxXZG9DvqC5x8pZ7JIhOXG0q3nEgMPvJkXOvXC
	Xoq/wPCd34brr4i5QdjCS9DdUVWl5xQ9io2UGksr/nOPoRjb3HarVfdXYc00rsI5fijyxu+xbzU
	BgT460PfDHZ6mfxHxySyGwTg8RfdpJBk+MJlJQTnF+985rAaPot7G4G/jt/AztmKRMTtmOpesg6
	FRrcVAOjSl/DRTCiZ1X5uOqz6qkviW9E5x4+zSpK+IhJlLisUvvqa7EUOLddOFHNbCa/pNtAhw3
	l87oUpkNYf69Pp+TIDI4v5YRMw/iY/+GWQOYyIzYjt6nAm21cU/cnfm3la5Oe2rdVEoISd0eZPX
	GJwT6dw8wWyTJh7xJwUpISJ3aUE3rBJXDYENhE+cTL/oSk1IXqerON93pHWgxa5Whj+KO6tiVLr
	QDKFwP6ILCS5jAIH1JoqIUhDbeat1OYzRe32Teoc8m//q4ZDwVl28A/6bZICS9HI122gvx/FJfL
	a1HPL4Au5yS6B4vdhEK553s4L1RRCBcOy9Sag6hxRh2fxd4CoOyQvN0iH/pqFF/p3n2T8cHrn6R
	IQYrNrLu6w27HL/7NJH5iefWLYqaZN8SSgx2R+UjiJehM2o9aFxNrwmYb65SvtdIuZKOZPBj+Bd
	3EFfovZFcPQXFl6wfbj+SVbD1jJBScwLvWoy+SckIs4Uhs/dlGFjV8tIS
X-Received: by 2002:a05:6a00:178d:b0:8dc:c906:5d9d with SMTP id d2e1a72fcca58-8de2cb4c35fmr3443250b3a.20.1796444389926;
        Fri, 04 Dec 2026 20:19:49 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f321asm2665620b3a.15.2026.12.04.20.19.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 20:19:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 04:19:48 +0000
Message-Id: <DNCIDZ692S9D.2D3LOO21BE7PI@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <martin.lau@linux.dev>,
 <john.fastabend@gmail.com>, <jakub@cloudflare.com>,
 <jiayuan.chen@linux.dev>, <sd@queasysnail.net>, <kuba@kernel.org>,
 <edumazet@kernel.org>, <ncardwell@google.com>, <kuniyu@google.com>,
 <pabeni@redhat.com>, <davem@davemloft.net>, <horms@kernel.org>,
 <willemb@google.com>, <eddyz87@gmail.com>, <memxor@gmail.com>,
 <song@kernel.org>, <yonghong.song@linux.dev>, <jolsa@kernel.org>,
 <emil@etsalapatis.com>, <ihor.solodrai@linux.dev>
Subject: Re: [PATCH bpf v2 1/2] bpf, sockmap: Reject a ULP on a socket with
 a psock
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Sechang Lim" <rhkrqnwk98@gmail.com>, <bpf@vger.kernel.org>,
 <netdev@vger.kernel.org>
In-Reply-To: <20261204061110.1929596-2-rhkrqnwk98@gmail.com>
References: <20261204061110.1929596-1-rhkrqnwk98@gmail.com> <20261204061110.1929596-2-rhkrqnwk98@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 10:11 PM Sechang Lim <rhkrqnwk98@gmail.com> wrote:
> @@ -147,11 +139,26 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
>  	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
>  		goto out_err;
>
> -	err = ulp_ops->init(sk);
> +	/* A ULP and a psock exclude each other. sk_psock_init() checks
> +	 * icsk_ulp_ops and sets the psock under the same lock.
> +	 */
> +	err = -EBUSY;
> +	write_lock_bh(&sk->sk_callback_lock);
> +	rcu_read_lock();
> +	if (!sk_psock(sk)) {
> +		icsk->icsk_ulp_ops = ulp_ops;

My diff had this bug and the next one, sorry.

TCP clones a listener without lock_sock().
"mptcp" has ->clone, so it passes the TCP_LISTEN check.
Any user can call setsockopt(TCP_ULP, "mptcp") on a plain TCP listener:

  CPU 0                              CPU 1, last ACK of a handshake
  icsk_ulp_ops = &subflow_ulp_ops
                                     tcp_check_req()
                                      inet_csk_clone_lock()
                                       sk_clone_lock() copies the ops
                                       subflow_ulp_clone()
                                        old_ctx is NULL
                                        mptcp_subflow_tcp_fallback()
                                         ctx->tcp_state_change <- oops
  subflow_ulp_init(): -EOPNOTSUPP
  icsk_ulp_ops = NULL

Without the patch icsk_ulp_ops of that listener stays NULL.

No ULP needs a socket that listens already.
mptcp_subflow_create_socket() calls tcp_set_ulp() on a new socket.
Lets refuse TCP_LISTEN for every ULP.
"mptcp" on a listener then returns -ENOTCONN, not -EOPNOTSUPP.
mptcp_connect.c makes that call and checks for -1 only.

> +	err = ulp_ops->init(sk);
> +	if (err) {
> +		icsk->icsk_ulp_ops = NULL;

icsk_ulp_ops of a live socket can go back to NULL now.
getsockopt(TCP_ULP) takes no lock and loads it twice.
The socket is not connected:

  thread 1: setsockopt(TCP_ULP, "tls")   thread 2: getsockopt(TCP_ULP)
  icsk_ulp_ops = &tcp_tls_ulp_ops
                                         if (!icsk->icsk_ulp_ops)
  tls_init(): -ENOTCONN
  icsk_ulp_ops = NULL
                                         icsk->icsk_ulp_ops->name <- NULL

Lets copy the name under rcu_read_lock(), like TCP_CONGESTION does.
tcp_unregister_ulp() calls synchronize_rcu().
So the ops stay valid after module_put() in the error path.

Both fixes are below, against the bpf tree without your patch.

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376..ba38480 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -4609,22 +4609,29 @@ int do_tcp_getsockopt(struct sock *sk, int level,
 			return -EFAULT;
 		return 0;
 	}
-	case TCP_ULP:
+	case TCP_ULP: {
+		const struct tcp_ulp_ops *ulp_ops;
+		char ulp_name[TCP_ULP_NAME_MAX] = {};
+
 		if (copy_from_sockptr(&len, optlen, sizeof(int)))
 			return -EFAULT;
 		len = min_t(unsigned int, len, TCP_ULP_NAME_MAX);
-		if (!icsk->icsk_ulp_ops) {
+
+		/* __tcp_set_ulp() clears icsk_ulp_ops when ->init() fails */
+		rcu_read_lock();
+		ulp_ops = READ_ONCE(icsk->icsk_ulp_ops);
+		if (ulp_ops)
+			memcpy(ulp_name, ulp_ops->name, sizeof(ulp_name));
+		else
 			len = 0;
-			if (copy_to_sockptr(optlen, &len, sizeof(int)))
-				return -EFAULT;
-			return 0;
-		}
+		rcu_read_unlock();
+
 		if (copy_to_sockptr(optlen, &len, sizeof(int)))
 			return -EFAULT;
-		if (copy_to_sockptr(optval, icsk->icsk_ulp_ops->name, len))
+		if (copy_to_sockptr(optval, ulp_name, len))
 			return -EFAULT;
 		return 0;
-
+	}
 	case TCP_FASTOPEN_KEY: {
 		u64 key[TCP_FASTOPEN_KEY_BUF_LENGTH / sizeof(u64)];
 		unsigned int key_len;
diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index b58045d..a1c17d1 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -144,7 +144,7 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
 		clear_bit(SOCK_SUPPORT_ZC, &sk->sk_socket->flags);

 	err = -ENOTCONN;
-	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
+	if (sk->sk_state == TCP_LISTEN)
 		goto out_err;

 	err = ulp_ops->init(sk);

But the fixes to sockmap don't seem to end.
So let's disable it in kconfig.

pw-bot: cr
