Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796648611;
	b=1TC2U4RRk/ZGfZArJynTx0ydktpmvYs8KkdmwYgxISRMC/CpBERmVZfxC+9iqOSVwqM5
	 LDN2pdjauJjYso/oJkXkHc5BC7m11Hvtj0WJ69y5E7f4oBrbAf7EuWXNdutJmMGFctqsv
	 8gCcbHEjYjrcklUgMHrYRUeZ1PRQBTP8BxZL5QaqKlHCWZPmZ8stcnqfaiF/aiMMrliCk
	 SAf+vkooMSfrv+UkBRVBhqoBv9rUc238CoQn0m8ZdOYEFDP9+kwXHV9Inao9qVndvN0HU
	 UhkVwtZkikmu/jAdl/UNKOTtyPTIijxjPk28u2bDKA+btIwD/pP/Te0IX0gtCMk5X/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HnVxqopRxtuuADY1J6l51OssH6AFiKpRpQIg4IjUkdQ=;
	b=4gtfEjK8uH3mMorKJTwBq9Zya74BVpDmngvpXDxVDO0Ox6b6dip/ZjgQkhUFOPgrwukm
	 56P4XJrrjpgN4Sim7ARHyvexHPy2+SU0c8+fdchZE4t2vXAftU7HlcgZfAunmCW3mYelr
	 9bgDBNuqHhcZZnT/FZfusqvymbJSPagmQL6VXTYG2wyhV1Al3HFkKKWfUFUNPpdxm+Nyb
	 4GEJ0wrR3uF9dHRMp8ftPRf3bl2Xz+25V56/EcYjj2sl3DQMGucKpv/QcNz4Zaummb5uU
	 qp3+SELVqi8ZH051w9CflT4chY31HBbVNsLn98TqmC+3Thw5L21Gld8eBUyOBv17zJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qHP0hzkT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9884A606A321
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 13:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9884A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qHP0hzkT
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so3465080c88.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 05:03:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796648609; cv=none;
        d=google.com; s=arc-20260327;
        b=pjpcXmK9QKiH3ItY/gCJlssMqIlJjSd1euvQLSLTaH8ggkmN11F0+z7AgwWBfenGdj
         mdZ9vT3mQXvwBd1J6GEptSQwWQJ3F45O3OBdbc3W5t5F418eOdyh3/Rcy/zY2gAydM5E
         eb1xJqfWft0Ob8suSH+Jk7iaP9aDVTrJlSvi6n8kuAG316N7UrFQl5tZ0EUw4WQjirJD
         vQM4x4aAzVc2ztDHH8k+sjVUyFzPg81GXu2qGZEd32q4obJ1BeMO0ge3xh9u0x8RLF6S
         DaweH5AlP1khUxoYzt933O0Nvu0KsVdMn/7E8FI0+ImfpUFCETtQJm5zaM1JYZsqmXoY
         MycQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HnVxqopRxtuuADY1J6l51OssH6AFiKpRpQIg4IjUkdQ=;
        fh=WtV285DuuzHW9KSJiAnKeBRS+zYnn/923cJMkj99h64=;
        b=oj4H0CP5KmgZmzY22mTyTaeF4GN/xiFHrHRqMizH0TY6xrG2Mrx0JVv4UalVm3NWEg
         ZTnqrldrXAoDn6Zk/HI9aerEh0KnoIW7tPZxCf/s5jobUUFvinNMS32cMIggpFQrgkoo
         axvT7wo3jxLieRQjHLCAgO/D5RBzj4PPIT1UuaZpPwPRvv9nGScK6a3vmNz2VHeeZfY+
         3vN4h4KrDvXCySdDsAdI1lD9v9ilX3e+LMIgSwZ++1NI1oBZk9KeOKu8NIS9E7gve76v
         BmINBrSvdueejA1uJ6GLsNCttpgOB6sP9OBh+PvKMShUB2bVm4HlxXajn1VYdxuqgkV7
         xPnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796648609; x=1797253409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HnVxqopRxtuuADY1J6l51OssH6AFiKpRpQIg4IjUkdQ=;
        b=qHP0hzkTe5/wpsPjR/OZWeVUcvBXObtoM/oj6yWd0GuRDnceo1g4LBbtRLpWfC8QCr
         K78DB2Z8t1WgM5nSbmpxa253lclidgkAxzjDsarkiXrqIbYevuo1wh3xp0OlmiTdsMLf
         K0RkE0P+f5S+vLjA0u/pvQDTKDqLGVfLS12z2RmZJiSlNJRhigdbscvU56R8q3hCcaPO
         FXPe5ZShsOCTU5JHK4SbqYqN3HEAOBHmTbrGGBnPrib3pVjKnFa/VR8qPQEUJSdW9YaV
         ZUf5tiCq93yWcGYngAVT3CpGquP8sqv5sab++TrGXuU5A1Nx2202GlaNebyC60hHfMAR
         Yxdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796648609; x=1797253409;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HnVxqopRxtuuADY1J6l51OssH6AFiKpRpQIg4IjUkdQ=;
        b=ux1mKSJ5zxSVyzcWMFS5hQeE0gBfgvRYANcAX3QEmshUHE3Rwl73DqdeEspUmIxTiA
         keI3USb2vVuFDLfdH7krtSszo1qy2FS7rHWLfv/JLK6WskXIDaR9AH1xErKg4u5oz9j+
         ZD3/GFiUrAxsw7ZJ4wllOOBA2K32Egq29Aq3HVvg9aCzNyONGP4WBG5AChj0V3dLTjkq
         ZhqQWPOhml48YL2V4NHRHsa5FHPc1OSfGUeUOFFNXbce8OejM4e4AvC+ebZ306h0x4Do
         tHIsERn+AVBYEHsaHvh1UA60EtgrvzGjbfcCrlXMW2Vy5J6AUTU20/Mc0GvB/jYvQWjL
         WhkA==
X-Forwarded-Encrypted: i=1; AL+hErFTHCORMVQWM7meKs1776YlakT843CYrPPsV1cf9Fnh+GIrmPEftNABLFErAdD02N7pRFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4Ji0GqT15qfy08nnxhE4fpdBcee/TTlZ9rzIs/YQNcSvCGW5p
	EPq7zbsKXQlEvJUX+xbylZVzWY6pa+VLhhuQEcteojRoRu16vMCyB6aPi4DIAKIQk/GHJlcLmEw
	lqqGk4gJsusqaUpubzvjquOwMRtXa72VHmZaNZoj8+162LqbqAT54Alkt
X-Gm-Gg: AZFdTZcwOnf8g+iZZjNCln3hqBdXdD3H6BkSoeHngyTyRXmwoDwskPD1eRfswWZWoR0
	A5by8Mk9izEi/jLoWVEmK3hTY85U1vbxzRwnliSJqq0mMEXi+ooDorQd+SWPzRbcjPEz0EPzUJe
	BQncQnCgLBILg9WseoX+ZdafCgCHFJLW0C6w3SQwXyfGX53hTvFmjyilc2Omk0m7UxDB51eige1
	DRC0Io4kwPxYkj7oqK54Y/whXdvnolSzskqVSUf81UCEux65QEZ3Z8QvHENpWhPBKx7idCz4HS4
	TyN2+EhlL3tzKYbV1ioyAHP7EwccVj8eBXD6lW49JgumPlr4/ufM6jLtIqyCz76X5k8ZL8MFDAF
	GWUh/dudioH0XjVqYbwLdlYSd5tkbhWVS8DQ8fnupqpr8ZpKzxYaPg3RkmQdaM28D3hqkcKICFf
	hn71O0UFTga7cSEzfvCoFHdxDtOdkcgUKloAtSQgZkFDYl+l/i
X-Received: by 2002:a05:701b:270e:b0:156:6676:d0e2 with SMTP id
 a92af1059eb24-1b5d70fb998mr9196249c88.10.1796648607310; Mon, 07 Dec 2026
 05:03:27 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205172057.53933-2-bestswngs@gmail.com> <CAAVpQUDV5kNyQbcQk2RsOeR5h8xJiQMo0yEdU-2cvXpoaKxcsQ@mail.gmail.com>
 <CANgPUi0EoeBv7tukRpp6P6vMtU5Os5f20+TAWneQXM1ftu3NHw@mail.gmail.com>
In-Reply-To: <CANgPUi0EoeBv7tukRpp6P6vMtU5Os5f20+TAWneQXM1ftu3NHw@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Mon, 7 Dec 2026 05:03:14 -0800
X-Gm-Features: Aa3M54pPFsUeK6pEinmKhBjNA7gSIDQcQoW_2Phn6s7kSo6ZblTGO-UlbDi3CKc
Message-ID: <CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhpUkFV0=1QQ@mail.gmail.com>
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

On Mon, Dec 7, 2026 at 3:10=E2=80=AFAM Weiming Shi <bestswngs@gmail.com> wr=
ote:
>
> Kuniyuki Iwashima <kuniyu@google.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=887=
=E6=97=A5=E5=91=A8=E4=B8=80 12:25=E5=86=99=E9=81=93=EF=BC=9A
> >
> > On Sat, Dec 5, 2026 at 9:21=E2=80=AFAM Weiming Shi <bestswngs@gmail.com=
> wrote:
> > >
> > > sk_clone() allocates newsk via sk_prot_alloc() without __GFP_ZERO. Wi=
th
> > > init_on_alloc off, sk_refcnt, sk_state, and sk_bpf_storage are
> > > uninitialized in security_sk_alloc(). sock_copy() skips sk_refcnt and
> > > calls security_sk_clone() while newsk is still half-initialized and
> > > newsk->sk_bpf_storage still points to the parent's storage. Early BPF
> > > hooks can call bpf_sk_storage_get() on newsk. It shifts by sk_state i=
n
> > > sk_fullsock(), dereferences sk_bpf_storage, and calls
> > > refcount_inc_not_zero(&newsk->sk_refcnt). Uninitialized sk_refcnt can
> > > cause early free after sk_clone() sets it to 2, or refcount saturatio=
n
> > > and underflow in sock_put():
> > >
> > >   refcount_t: underflow; use-after-free.
> > >   kernel BUG at lib/refcount.c:37!
> > >   Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
> > >   RIP: 0010:refcount_warn_saturate (lib/refcount.c:37)
> > >   Call Trace:
> > >    <IRQ>
> > >    bpf_sk_storage_get_tracing (net/core/bpf_sk_storage.c:261)
> > >    bpf_prog_f686ef25e9cfe862_skst_fe+0x83/0xd3
> > >    bpf_trampoline_6442635922+0x4c/0xb4
> > >    sk_filter_charge (net/core/filter.c:1255)
> > >    sk_clone (net/core/sock.c:2594)
> > >    inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1217)
> > >    tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:550)
> > >    tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1700)
> > >    tcp_check_req (net/ipv4/tcp_minisocks.c:934)
> > >    tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2173)
> > >   Kernel panic - not syncing: Fatal exception
> > >
> > > Initialize sk_refcnt, sk_state, and sk_bpf_storage in sk_prot_alloc()
> > > when __GFP_ZERO is not set. Remove the conditional refcount_set() in
> > > bpf_sk_storage_clone().  Move security_sk_clone() out of sock_copy() =
to
> > > after the clone is initialized and before it is exposed: before
> > > security_inet_csk_clone() in inet_csk_clone_lock() and
> > > mptcp_sk_clone_init(), and before sctp_sock_migrate() in
> > > sctp_clone_sock().
> > >
> > > Fixes: 30897832d8b9 ("bpf: Allow local storage to be used from LSM pr=
ograms")
> > > Reported-by: <co+c4bff1ab7d214997@bugs.sh>
> > > Assisted-by: LLM
> >
> > This tag is obsolete.
>
> Will remove it in v3.
>
> >
> >
> > > Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> > > ---
> > > v2:
> > >   - Move security_sk_clone() out of sock_copy() into inet_csk_clone_l=
ock(),
> > >     mptcp_sk_clone_init(), and sctp_clone_sock() (Kuniyuki Iwashima).=
 Place
> > >     it before sctp_sock_migrate() in sctp_clone_sock(), since migrati=
on
> > >     already exposes and unlocks newsk via assoc->base.sk.
> > >   - Document the caller requirement in sk_clone().
> > > v1: https://lore.kernel.org/netdev/20261202185641.4035600-2-bestswngs=
@gmail.com/
> > >
> > >  include/net/bpf_sk_storage.h    |  7 +++++++
> > >  net/core/bpf_sk_storage.c       |  7 -------
> > >  net/core/sock.c                 | 12 ++++++++----
> > >  net/ipv4/inet_connection_sock.c |  1 +
> > >  net/mptcp/protocol.c            |  1 +
> > >  net/sctp/socket.c               |  2 ++
> > >  6 files changed, 19 insertions(+), 11 deletions(-)
> > >
> > > diff --git a/include/net/bpf_sk_storage.h b/include/net/bpf_sk_storag=
e.h
> > > index 2926f1f00d65..6435c319ef11 100644
> > > --- a/include/net/bpf_sk_storage.h
> > > +++ b/include/net/bpf_sk_storage.h
> > > @@ -29,6 +29,10 @@ struct sk_buff;
> > >  struct nlattr;
> > >
> > >  #ifdef CONFIG_BPF_SYSCALL
> > > +static inline void bpf_sk_storage_init(struct sock *sk)
> > > +{
> > > +       RCU_INIT_POINTER(sk->sk_bpf_storage, NULL);
> > > +}
> > >  int bpf_sk_storage_clone(const struct sock *sk, struct sock *newsk);
> > >  struct bpf_sk_storage_diag *
> > >  bpf_sk_storage_diag_alloc(const struct nlattr *nla_stgs);
> > > @@ -38,6 +42,9 @@ int bpf_sk_storage_diag_put(struct bpf_sk_storage_d=
iag *diag,
> > >                             int stg_array_type,
> > >                             unsigned int *res_diag_size);
> > >  #else
> > > +static inline void bpf_sk_storage_init(struct sock *sk)
> > > +{
> > > +}
> > >  static inline int bpf_sk_storage_clone(const struct sock *sk,
> > >                                        struct sock *newsk)
> > >  {
> > > diff --git a/net/core/bpf_sk_storage.c b/net/core/bpf_sk_storage.c
> > > index 1c59300af05c..02203b89e16e 100644
> > > --- a/net/core/bpf_sk_storage.c
> > > +++ b/net/core/bpf_sk_storage.c
> > > @@ -164,13 +164,6 @@ int bpf_sk_storage_clone(const struct sock *sk, =
struct sock *newsk)
> > >         if (!sk_storage || hlist_empty(&sk_storage->list))
> > >                 goto out;
> > >
> > > -       /*
> > > -        * The maps lead to newsk as soon as an element is linked, bu=
t
> > > -        * sk_clone() sets sk_refcnt only later.  Until then it holds=
 whatever
> > > -        * the slab object held before: no reference can be had yet.
> > > -        */
> > > -       refcount_set(&newsk->sk_refcnt, 0);
> > > -
> > >         hlist_for_each_entry_rcu(selem, &sk_storage->list, snode) {
> > >                 struct bpf_local_storage_elem *copy_selem;
> > >                 struct bpf_local_storage_map *smap;
> >
> > Why are these churn still needed ?
>
> Sorry, I forgot to explain this in the commit message.
>
> bpf_sk_storage_init() was only to avoid #ifdef CONFIG_BPF_SYSCALL in
> sk_prot_alloc(), and zeroing sk_refcnt in sk_prot_alloc() made this
> refcount_set() redundant. I can drop the bpf_sk_storage.{h,c} changes in
> v3 and use #ifdef in sk_prot_alloc() instead.
>
> >
> >
> > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > index 5675053625e6..a4c0075aa4c4 100644
> > > --- a/net/core/sock.c
> > > +++ b/net/core/sock.c
> > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const s=
truct sock *osk)
> > >
> > >  #ifdef CONFIG_SECURITY_NETWORK
> > >         nsk->sk_security =3D sptr;
> > > -       security_sk_clone(osk, nsk);
> > >  #endif
> > >  }
> > >
> > > @@ -2283,6 +2282,11 @@ static struct sock *sk_prot_alloc(struct proto=
 *prot, gfp_t priority,
> > >                 sk =3D kmalloc(prot->obj_size, priority);
> > >
> > >         if (sk !=3D NULL) {
> > > +               if (!(priority & __GFP_ZERO)) {
> > > +                       refcount_set(&sk->sk_refcnt, 0);
> > > +                       WRITE_ONCE(sk->sk_state, 0);
> > > +                       bpf_sk_storage_init(sk);
> > > +               }
> >
> > Same.
>
> I tested a kernel with only security_sk_clone() moved and
> init_on_alloc=3D0. security_sk_alloc() right below still runs before
> sock_copy(), so an lsm/sk_alloc_security prog calling
> bpf_sk_storage_get() hits uninitialized sk_state/sk_refcnt/sk_bpf_storage=
,
> or a dangling sk_bpf_storage on a recycled tcp_sock:

Well, simply block bpf_sk_storage_get() from the hooks
in the verifier side then.

No one has hit this, so there are no real use cases.



>
>   BUG: KASAN: slab-use-after-free in bpf_sk_storage_get+0x5ae/0x690
>   Call Trace:
>     <IRQ>
>     bpf_sk_storage_get+0x5ae/0x690
>     bpf_prog_1d4816f59791fee8_check_sk_alloc+0x43/0x60
>     bpf_trampoline_6442564797+0x65/0xfd
>     security_sk_alloc+0x168/0x230
>     sk_prot_alloc+0x122/0x280
>     sk_clone+0x81/0x1800
>     inet_csk_clone_lock+0x37/0x7b0
>
> Also in sk_clone(), sk_filter_charge() runs before
> bpf_sk_storage_clone(), where 22f100bd0134 zeroes newsk->sk_refcnt only
> if the parent has sk_storage. Our fentry/sk_filter_charge reproducer
> still panics on refcount underflow unless sk_refcnt is zeroed earlier.
>
> >
> >
> > >                 if (security_sk_alloc(sk, family, priority))
> > >                         goto out_free;
> > >
> > > @@ -2507,6 +2511,8 @@ static void sk_init_common(struct sock *sk)
> > >   *
> > >   * If @lock is true, the clone is locked by bh_lock_sock(), and
> > >   * caller must unlock socket even in error path by bh_unlock_sock().
> > > + * Caller must call security_sk_clone() once the clone is initialize=
d
> > > + * and before exposing it to concurrent readers.
> > >   */
> >
> > No need to add doc.
>
> Ok, will drop it in v3
>
> Thanks,
> Weiming
