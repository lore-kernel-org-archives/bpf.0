Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617539;
	b=v8JWxTeIx/G16+o/Orcpms9BnUzVGipLtifaOdko/iiptE5prQakpjsaWXLsx4j4zXo3
	 fQp+NgbDLZEle8c4G9fJzKxvrQdgzYT3mZza3Z0wT33dTPeqW8Qp+EwEMLzS/YjB87E84
	 kzWFiYVJBvq88qH+3OCnlcRruy7TJ6gmSFMPiNemrbEewMczr6796Du67ydwXHbhBc+dy
	 U3JXZxfVX7nGgH+8nk6Lg1QeY0QUJ+5UMVF1JuMU/BRPag1SobA+XYGfEXdURVNdCHSGi
	 YwWr7mNJhfKyrjNDIqmHtG7rM2+s2x1O7iJKp2zL394CJXMmHp0F7FlDJX6jCKQeSjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
	b=M4qpKL5jy99HfARHfHdKQZSEt3R5rinjxKVUohKQWvDj/uBgLuMVIxh78je+gOYC4ZRV
	 8iIHZlme3W8IBCChg816CjMZNFHAHKeEsiDGmQX/Gvl5iTEHp0990pgOF0zTjywxFmniW
	 e4RW/GNSxwxsldGxHkRJvLAIRe96hI7YoVEkRiB8Hn9+aXINAtcQVgsr+RfA4kMUqAUqu
	 XNpCQlcGhCKZJZIDey9d5bcq4sNzP96xBg5piXGWGE7Rb4wYs7ypSoZl1ABwreozjC5XV
	 0Bso8lE1EvPpagCD3KPXYqvahOYss6O46yvFnjDVpb9dKzjwcztVWbcSxLJLz2f6e9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXvA6bPc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E58606A69C
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 04:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E58606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RXvA6bPc
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d60183f9so3443000c88.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 20:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796617537; cv=none;
        d=google.com; s=arc-20260327;
        b=WLiaY4RARudivnYr2Dz4Fu9dSaLbQ2VxJkPTktFdrNJEDEN1dp8ykZ9aIjw1cd2K9Q
         ZvJcVIMqsWewpms7RLo4szzGS/HDlD8c3kLvsDt5ETZlHaQAAAAiJDNThbFT76pB+jEN
         NEclr5ltsyTF7gvEHV/YMw4puPGUtnV96EEOBrlaflxmNhTB1B/DWBKks+U5lBpS3QZG
         JWI7QmrqG1BjoUcWN+MB8O31mR2wQzezLSwWM1tR8nsWpmiVtw8/+aF+/C/uspRJngKQ
         t4urQgIDqAvtFAsP+/NZHipqu9voMITuyq993gObMQiWmEkWdj+NJd/xYT0U1LduIi0N
         MUPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        fh=Ta4cawhFpdXfdmjbRKl2PDXUp2fZdW3+tYfG0Jv5+9k=;
        b=ay70WLetp9DHjERgbgjjcd70UnxK16KRkmMd+1cA1nib3gMwl2GvXm8k4eMK3nAawY
         Bu/DyCLklyjNEMe4iyQi0jzBUzlK9/Blfc5imGvxPQ4vlSTWDDoZbGkajwQ4OzBU7fNj
         nvplfzX5wgMK5p++6Wrn9clct7MWpC6uy/rx0jqDgi6ymsRC3s/2IlMGRZuidaIJH5EY
         qX+D2hzRjKEdIERsnlNOeeeVmv7i7Vn9nnjyNShTiv/vA7uJ0Vk2+kRb1l/UEy1MpaBn
         XCu8rD2szLxILrgZe3M2j+NMyMnn2UmF9SnWDsjHzCLJapbgW4S9KX0yr1+22+CVkO3j
         1g4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796617537; x=1797222337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        b=RXvA6bPceZsB7bpP6iJCncRcnOP0+dBF3Z4gxRfaEHqAnwmaPxBVvrokndHITQpI9Z
         VnkG2cAWxZcekZl5Bk3IJZ183fKz4B0fQMgAnEEzXYuwR7Nn477gfvdtb9Aq6bHEz361
         RxLSxeDYapU2VR1SXV+EqLuVa4tobkN07m5aO3KUFbzalw7v2bjvHrckjIX8XBh1LTsE
         rem45pnBSVEM7NM6fkgz76SgK2ICSAwxi+vsCrKgNBtYzo3yzxDZ7S+qfbDVETWSp2SG
         B+TcgOpB6TIpAZ9fB6bCGASq59JQctSMZXjkX+s1FbD+4FnI9JVLl0I/CFYnLdoU1YDd
         Yy+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617537; x=1797222337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/jz1pu8gdf/7Ec8BLhBwk7HUGg5lCOnRuxNwkHU1wiw=;
        b=eQYrhD8zTdVUek4EmhXuIeboXFf1KDryoRYAVXPcWvMz7hxxAAe5RZ2BtqhcDkjv+p
         ArgmvsmO4biU+fvSJFIeYLZC/kVGJmEhmikx9sP5BPT6E1fxEIx+lvh9G89iTuSdL85O
         hsl5q6IomoNEvx6ebq8qOXWQJnw8l1O99NWaHpFuZS0m3CvUOB85O1EFw2HR4uLp8r/e
         OslgRVIluhczs9YajAR4Wov74w8yqRUiNFzDMWg1cBtS6BO3wYCSYMu2YQwr+YXi6fo3
         RGq3okaD3p5OjwU26s1mUNlqlnUXIEOaJ23fPYTb+hwfXPRRSWxyJe6itGIEVK0QsFxn
         OtMA==
X-Forwarded-Encrypted: i=1; AL+hErFjllKJccecJM7QGFFGpjRVnxgREPZUYu4uYOpKhQLIAYDYKsfqupxCoYBHeA5mim+ZjEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TvE9yX1u4RH0CPWlhcc7E45w8TMAUvrM0v7OY3nn7PCAEjTuM
	qDTkE+Roys73YtizRZtpiOG2J480DHTCgfI1u96ZaCXV1ofVNZ77GaV0m/einhSpvULIpq+ubiA
	wCuoecR00+UyHZtS+mH7MuKRoAEGn9jEtsOsuy+7Om1QKtaKMtVOOjpJ3
X-Gm-Gg: AZFdTZdjNovKquo8tMGujFIf5DzEPua1XRHskgm4Gowe0nWVR/ApAK4aY3c7nsaneKs
	h3KSsJk11s0gW667AsE+HPgpmvg9+Yo46QBBHajpZ+0Xu053GwMSw1pUqtouaVUCkuwVYboD2ny
	BxR/WAERhb/EBiIs+6Wbf64Oz/tICIUnds/wF9572ah4iIgZXGBGz8cTKTrYo3N3GO+w59mHzVl
	N4Rm21aNNstSkYepJiACDNCizWTksFBdzob5ck9IPNg6Vx5BYhWyGnEo/C0JKo9mNGdfZWmKJM1
	cz565j3MtuJnIRWbtE9EkxrWXN1OoDCaaLCXVQzydiTPBRKigKWvw27kC1BL02KgXxN9nIuf+Rc
	lnmVEr/LgDVCBxDhWhaKkutnQvKWM6AReFLXyXt8u8RSb42DMtE0cajLmdcU9CywZwsL6HB7j3u
	K+1ny18UqJQYKAZEcdaDnxg6adzXkMDJ/1tMuN+Fh4gnlN0exw
X-Received: by 2002:a05:7023:e4b:10b0:1b5:25e:958d with SMTP id
 a92af1059eb24-1b5d705e2d9mr9337064c88.5.1796617535851; Sun, 06 Dec 2026
 20:25:35 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205172057.53933-2-bestswngs@gmail.com>
In-Reply-To: <20261205172057.53933-2-bestswngs@gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Sun, 6 Dec 2026 20:25:23 -0800
X-Gm-Features: Aa3M54olAiuvu5Kn4DQQ57avolOIU92zW0RlAhHlijRv2hG1ZW6E9JtPlnPdLY0
Message-ID: <CAAVpQUDV5kNyQbcQk2RsOeR5h8xJiQMo0yEdU-2cvXpoaKxcsQ@mail.gmail.com>
Subject: Re: [PATCH net v2] net: init sk_refcnt, sk_state, sk_bpf_storage on clone
To: Weiming Shi <bestswngs@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Neal Cardwell <ncardwell@google.com>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
	Xin Long <lucien.xin@gmail.com>, netdev@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-sctp@vger.kernel.org, bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, 
	Xiang Mei <xmei5@asu.edu>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:21=E2=80=AFAM Weiming Shi <bestswngs@gmail.com> wr=
ote:
>
> sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. With
> init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt and
> calls security_sk_clone() while newsk is still half-initialized and
> newsk->sk_bpf_storage still points to the parent's storage. Early BPF
> hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state in
> sk_fullsock(), dereferences sk_bpf_storage, and calls
> refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt can
> cause early free after sk_clone() sets it to 2, or refcount saturation
> and underflow in sock_put():
>
>   refcount_t: underflow; use-after-free.
>   kernel BUG at lib/refcount.c:37!
>   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
>   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
>   Call Trace:
>    <IRQ>
>    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
>    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
>    bpf_trampoline_6442635922+0x4c/0xb4
>    sk_filter_charge (net/core/filter.c:1255)
>    sk_clone (net/core/sock.c:2594)
>    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
>    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
>    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
>    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
>    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
>   Kernel panic - not syncing: Fatal exception
>
> Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc()
> when __GFP_ZERO is not set. Remove the conditional refcount_set() in
> bpf_sk_storage_clone().  Move security_sk_clone() out of sock_copy() to
> after the clone is initialized and before it is exposed: before
> security_inet_csk_clone() in inet_csk_clone_lock() and
> mptcp_sk_clone_init(), and before sctp_sock_migrate() in
> sctp_clone_sock().
>
> Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM progra=
ms")
> Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> Assisted-by: LLM

This tag is obsolete.


> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---
> v2:
>   - Move security_sk_clone() out of sock_copy() into inet_csk_clone_lock(=
),
>     mptcp_sk_clone_init(), and sctp_clone_sock() (Kuniyuki Iwashima). Pla=
ce
>     it before sctp_sock_migrate() in sctp_clone_sock(), since migration
>     already exposes and unlocks newsk via assoc->base.sk.
>   - Document the caller requirement in sk_clone().
> v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs@gma=
il.com/
>
>  include/net/bpf_sk_storage.h    |  7 +++++++
>  net/core/bpf_sk_storage.c       |  7 -------
>  net/core/sock.c                 | 12 ++++++++----
>  net/ipv4/inet_connection_sock.c |  1 +
>  net/mptcp/protocol.c            |  1 +
>  net/sctp/socket.c               |  2 ++
>  6 files changed, 19 insertions(+), 11 deletions(-)
>
> diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storage.h
> index 2926f1f00d65..6435c319ef11 100644
> --- a/include/net/bpf_sk_storage.h
> +++ b/include/net/bpf_sk_storage.h
> @@ -29,6 +29,10 @@ struct sk_buff;
>  struct nlattr;
>
>  #ifdef CONFIG_BPF_SYSCALL
> +static inline void bpf_sk_storage_init(struct sock *sk)
> +{
> +       RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> +}
>  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
>  struct bpf_sk_storage_diag *
>  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_diag =
*diag,
>                             int stg_array_type,
>                             unsigned int *res_diag_size);
>  #else
> +static inline void bpf_sk_storage_init(struct sock *sk)
> +{
> +}
>  static inline int bpf_sk_storage_clone(const struct sock *sk,
>                                        struct sock *newsk)
>  {
> diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> index 1c59300af05c..02203b89e16e 100644
> --- a/net/core/bpf_sk_storage.c
> +++ b/net/core/bpf_sk_storage.c
> @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk, stru=
ct sock *newsk)
>         if (!sk_storage || hlist_empty(&sk_storage->list))
>                 goto out;
>
> -       /*
> -        * The maps lead to newsk as soon as an element is linked, but
> -        * sk_clone() sets sk_refcnt only later.  Until then it holds wha=
tever
> -        * the slab object held before: no reference can be had yet.
> -        */
> -       refcount_set(&newsk->sk_refcnt, 0);
> -
>         hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
>                 struct bpf_local_storage_elem *copy_selem;
>                 struct bpf_local_storage_map *smap;

Why are these churn still needed ?


> diff --git a/net/core/sock.c b/net/core/sock.c
> index 5675053625e6..a4c0075aa4c4 100644
> --- a/net/core/sock.c
> +++ b/net/core/sock.c
> @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const struc=
t sock *osk)
>
>  #ifdef CONFIG_SECURITY_NETWORK
>         nsk->sk_security =3D sptr;
> -       security_sk_clone(osk, nsk);
>  #endif
>  }
>
> @@ -2283,6 +2282,11 @@ static struct sock *sk_prot_alloc(struct proto *pr=
ot, gfp_t priority,
>                 sk =3D kmalloc(prot->obj_size, priority);
>
>         if (sk !=3D NULL) {
> +               if (!(priority & __GFP_ZERO)) {
> +                       refcount_set(&sk->sk_refcnt, 0);
> +                       WRITE_ONCE(sk->sk_state, 0);
> +                       bpf_sk_storage_init(sk);
> +               }

Same.


>                 if (security_sk_alloc(sk, family, priority))
>                         goto out_free;
>
> @@ -2507,6 +2511,8 @@ static void sk_init_common(struct sock *sk)
>   *
>   * If @lock is true, the clone is locked by bh_lock_sock(), and
>   * caller must unlock socket even in error path by bh_unlock_sock().
> + * Caller must call security_sk_clone() once the clone is initialized
> + * and before exposing it to concurrent readers.
>   */

No need to add doc.

---
pw-bot: cr
